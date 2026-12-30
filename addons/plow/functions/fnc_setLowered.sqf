#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Raises or lowers the plow after checking the request. Runs on the server.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Unit that asked <OBJECT>
 * 2: Lower the plow <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, player, true] call kolmiabv_plow_fnc_setLowered
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]], ["_unit", objNull, [objNull]], ["_lower", false, [false]]];
TRACE_3("setLowered",_vehicle,_unit,_lower);

if !([_vehicle, _unit] call FUNC(canToggle)) exitWith {};
if (_lower isEqualTo (_vehicle getVariable [QGVAR(lowered), false])) exitWith {};

_vehicle setVariable [QGVAR(lowered), _lower, true];
_vehicle animateSource [getText (configOf _vehicle >> QGVAR(animation)), [PLOW_RAISED, PLOW_LOWERED] select _lower, [1, BROKEN_SPEED] select ([_vehicle] call FUNC(getDamage) >= BROKEN_DAMAGE)];
[QGVAR(limitSpeed), [_vehicle, _lower], _vehicle] call CBA_fnc_targetEvent;

// The handler removes itself. Do not start a second one if the plow is moved up and down quickly
if (_lower && {!(_vehicle getVariable [QGVAR(isClearing), false])}) then {
    _vehicle setVariable [QGVAR(isClearing), true];
    _vehicle setVariable [QGVAR(reportedDamage), [_vehicle] call FUNC(getDamage)];

    [{
        params ["_args", "_handle"];
        _args params ["_vehicle", "_held"];

        if (!alive _vehicle || {!(_vehicle getVariable [QGVAR(lowered), false])}) exitWith {
            [_handle] call CBA_fnc_removePerFrameHandler;
            _vehicle setVariable [QGVAR(isClearing), false];
            [_vehicle, _held] call FUNC(dropMines);
        };

        [_vehicle] call FUNC(reportDamage);
        _args set [1, [_vehicle, _held] call FUNC(clearMines)];
    }, CHECK_INTERVAL, [_vehicle, []]] call CBA_fnc_addPerFrameHandler;
};
