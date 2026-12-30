#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Removes or sets off the mines at the blade of a lowered plow. Runs on the server.
 * The game sets off antipersonnel mines about 0.7 m ahead of the plow, before the blade is there. So mines close
 * ahead are held, without simulation, until the blade reaches them or they are out of its way again.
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

private _config = configOf _vehicle;
if (_vehicle animationSourcePhase getText (_config >> QGVAR(animation)) > PLOW_LOWERED + 0.05 || {[_vehicle] call FUNC(getDamage) >= BROKEN_DAMAGE}) exitWith {
    [_held] call FUNC(releaseMines);
    []
};

private _blade = _vehicle modelToWorld (_vehicle selectionPosition [getText (_config >> QGVAR(point)), "Memory"]);
getArray (_config >> QGVAR(size)) params ["_halfWidth", "_reach"];
private _dir = getDir _vehicle;
private _isMoving = velocityModelSpace _vehicle select 1 >= MIN_FORWARD_SPEED;

// From behind the blade to HOLD_DISTANCE ahead of it
private _center = _blade getPos [(HOLD_DISTANCE - _reach) / 2, _dir];
private _mines = [_center, _halfWidth, (HOLD_DISTANCE + _reach) / 2, _dir] call EFUNC(common,getMinesInBox);
[_held - _mines] call FUNC(releaseMines);
_held = _held arrayIntersect _mines;

private _wear = 0; // In anti-tank mines
private _triggered = (_vehicle getVariable [QGVAR(triggered), []]) select {!isNull _x};
{
    // The blast that replaces a mine is a mine itself until it goes off. Do not count it again
    if (typeOf _x in [QGVAR(blast), QGVAR(blastSmall)]) then {continue};

    private _ahead = (getPosWorld _x vectorDiff AGLToASL _blade) vectorDotProduct [sin _dir, cos _dir, 0];

    // Placed charges and IEDs always go off, buried mines only sometimes
    if ((typeOf _x) isKindOf ["PipeBombBase", configFile >> "CfgAmmo"]) then {
        // It can take a moment until a charge on another machine is gone. Its own blast damages the plow
        if (_isMoving && _ahead < _reach && {!(_x in _triggered)}) then {
            _triggered pushBack _x;
            [QGVAR(detonate), _x] call CBA_fnc_globalEvent;
        };
        continue
    };

    if (_isMoving && _ahead < BLADE_DISTANCE) then {
        _wear = _wear + ([_x] call FUNC(removeMine));
        continue
    };
    if !(_x in _held) then {
        _held pushBack _x;
        _x enableSimulationGlobal false;
    };
} forEach _mines;

_vehicle setVariable [QGVAR(triggered), _triggered];

if (_wear > 0) then {
    TRACE_2("plow hit",_vehicle,_wear);
    [QGVAR(changeDamage), [_vehicle, _wear / GVAR(maxHits)], _vehicle] call CBA_fnc_targetEvent;
};

_held select {!isNull _x}
