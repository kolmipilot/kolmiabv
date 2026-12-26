#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Removes or sets off the mines at the blade of a lowered plow. Runs on the server.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player] call kolmiabv_plow_fnc_clearMines
 *
 * Public: No
 */

params ["_vehicle"];

private _hits = _vehicle getVariable [QGVAR(hits), 0];
if (_hits >= GVAR(maxHits)) exitWith {};
if (velocityModelSpace _vehicle select 1 < MIN_FORWARD_SPEED) exitWith {};

private _config = configOf _vehicle;
if (_vehicle animationSourcePhase getText (_config >> QGVAR(animation)) > PLOW_LOWERED + 0.05) exitWith {};

private _blade = _vehicle modelToWorld (_vehicle selectionPosition [getText (_config >> QGVAR(point)), "Memory"]);
getArray (_config >> QGVAR(size)) params ["_halfWidth", "_halfLength"];

private _oldHits = _hits;
private _triggered = (_vehicle getVariable [QGVAR(triggered), []]) select {!isNull _x};
{
    // The blast that replaces a mine is a mine itself until it goes off. Do not count it again
    if (typeOf _x isEqualTo QGVAR(blast)) then {continue};

    // Placed charges and IEDs always go off, buried mines only sometimes
    private _isCharge = (typeOf _x) isKindOf ["PipeBombBase", configFile >> "CfgAmmo"];

    if (_isCharge) then {
        // It can take a moment until a charge on another machine is gone. Count it once
        if !(_x in _triggered) then {
            _triggered pushBack _x;
            [QGVAR(detonate), _x] call CBA_fnc_globalEvent;
            _hits = _hits + 1;
        };
    } else {
        private _position = getPosATL _x;
        deleteVehicle _x;

        if (random 1 < GVAR(detonationChance)) then {
            triggerAmmo createVehicle [QGVAR(blast), _position, [], 0, "CAN_COLLIDE"];
            _hits = _hits + 1;
        };
    };
} forEach ([_blade, _halfWidth, _halfLength, getDir _vehicle] call EFUNC(common,getMinesInBox));

_vehicle setVariable [QGVAR(triggered), _triggered];

if (_hits isNotEqualTo _oldHits) then {
    TRACE_2("plow hit",_vehicle,_hits);
    _vehicle setVariable [QGVAR(hits), _hits, true];
};
