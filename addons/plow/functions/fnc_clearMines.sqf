#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Removes or sets off the mines at the blade of a lowered plow. Runs on the server.
 * The game sets off antipersonnel mines about 0.7 m ahead of the plow, before the blade is there. So mines close
 * ahead are held, without simulation, until the blade reaches them or they are out of its way again.
 * In a turn a mine can pass the edge of the blade, and the game would set it off beside the hull with its full force. So
 * mines are held on both sides too, and one that gets under the vehicle behind the blade counts as a mine at the blade.
 * Mines that the plow never touches work again when the vehicle is RELEASE_DISTANCE away.
 * This starts as soon as the plow moves down. That takes seconds, and a vehicle that drives meets mines meanwhile.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Mines held so far <ARRAY of OBJECTs>
 *
 * Return Value:
 * Mines held now <ARRAY of OBJECTs>
 *
 * Example:
 * [vehicle player, []] call kolmiabv_plow_fnc_clearMines
 *
 * Public: No
 */

params ["_vehicle", "_held"];

GVAR(taken) = GVAR(taken) select {!isNull _x};

private _config = configOf _vehicle;
if ([_vehicle] call FUNC(getDamage) >= BROKEN_DAMAGE) exitWith {
    [_vehicle, _held] call FUNC(dropMines);
    []
};

private _blade = _vehicle modelToWorld (_vehicle selectionPosition [getText (_config >> QGVAR(point)), "Memory"]);
getArray (_config >> QGVAR(size)) params ["_halfWidth", "_reach", "_length"];
private _dir = getDir _vehicle;
private _speed = velocityModelSpace _vehicle select 1;
private _isMoving = _speed >= MIN_FORWARD_SPEED;
private _isReversing = _speed <= -MIN_FORWARD_SPEED;
// In a turn the hull sweeps over more ground than the blade, and a held mine that it came close to goes off once it is let go
private _isTurning = abs (angularVelocityModelSpace _vehicle select 2) >= MIN_TURN_SPEED;
private _laneHalfWidth = _halfWidth + ([0, TURN_MARGIN] select _isTurning);

// From behind the vehicle to HOLD_DISTANCE ahead of the blade, and further ahead at speed
private _front = HOLD_DISTANCE + HOLD_TIME * (_speed max 0);
private _behind = _length + RELEASE_DISTANCE;
private _center = _blade getPos [(_front - _behind) / 2, _dir];
private _mines = [_center, _halfWidth + RELEASE_DISTANCE, (_front + _behind) / 2, _dir] call EFUNC(common,getMinesInBox);
[_held - _mines] call FUNC(releaseMines);
_held = _held arrayIntersect _mines;

private _wear = 0; // In anti-tank mines
{
    // The blast that replaces a mine is a mine itself until it goes off. Do not count it again
    if (typeOf _x in [QGVAR(blast), QGVAR(blastSmall)]) then {continue};

    private _offset = getPosWorld _x vectorDiff AGLToASL _blade;
    private _ahead = _offset vectorDotProduct [sin _dir, cos _dir, 0];
    private _side = abs (_offset vectorDotProduct [cos _dir, -sin _dir, 0]);
    private _isInLane = _side <= _laneHalfWidth && {_ahead >= -_length};

    // Placed charges and IEDs always go off, buried mines only sometimes
    if ((typeOf _x) isKindOf ["PipeBombBase", configFile >> "CfgAmmo"]) then {
        // It can take a moment until a charge on another machine is gone. Its own blast damages the plow
        if (_isMoving && _isInLane && _ahead < _reach && {!(_x in GVAR(taken))}) then {
            GVAR(taken) pushBack _x;
            [QGVAR(detonate), _x] call CBA_fnc_globalEvent;
        };
        continue
    };

    // Still there after it was removed. Never let it work again
    if (_x in GVAR(taken)) then {
        deleteVehicle _x;
        continue
    };

    if (_isMoving && _isInLane && _ahead < BLADE_DISTANCE) then {
        _wear = _wear + ([_x] call FUNC(removeMine));
        continue
    };
    // The plow does not protect the rear of a vehicle that reverses
    private _reachBehind = [_length, _reach] select _isReversing;
    if (!(_x in _held) && {_side <= _halfWidth + HOLD_MARGIN} && {_ahead >= -_reachBehind}) then {
        _held pushBack _x;
        _x enableSimulationGlobal false;
    };
} forEach _mines;

if (_wear > 0) then {
    TRACE_2("plow hit",_vehicle,_wear);
    [QGVAR(changeDamage), [_vehicle, _wear / GVAR(maxHits)], _vehicle] call CBA_fnc_targetEvent;
};

(_held - GVAR(taken)) select {!isNull _x}
