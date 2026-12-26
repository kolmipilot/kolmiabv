#include "script_component.hpp"

if (hasInterface) then {
    ["vehicle", {
        params ["", "_vehicle"];
        [_vehicle] call FUNC(startScreens);
    }, true] call CBA_fnc_addPlayerEventHandler;
};

// A new driver or commander can take over while the hatch is open or closed
{
    ["Tank", _x, {
        params ["_vehicle"];
        if (getNumber (configOf _vehicle >> QGVAR(lockTurret)) isNotEqualTo 1) exitWith {};
        // The state of the crew is up to date one frame later
        [LINKFUNC(updateTurretLock), [_vehicle]] call CBA_fnc_execNextFrame;
    }] call CBA_fnc_addClassEventHandler;
} forEach ["getIn", "getOut", "seatSwitched", "local"];

// The game tells only the machine of the driver, but the turret can belong to the machine of the commander
["Tank", "turnOut", {
    params ["_vehicle", "_unit"];
    if (getNumber (configOf _vehicle >> QGVAR(lockTurret)) isNotEqualTo 1 || {_unit isNotEqualTo driver _vehicle} || {!local _unit}) exitWith {};
    [QGVAR(driverHatch), [_vehicle, _unit, true]] call CBA_fnc_globalEvent;
}] call CBA_fnc_addClassEventHandler;

["Tank", "turnIn", {
    params ["_vehicle", "_unit"];
    if (getNumber (configOf _vehicle >> QGVAR(lockTurret)) isNotEqualTo 1 || {_unit isNotEqualTo driver _vehicle} || {!local _unit}) exitWith {};
    [QGVAR(driverHatch), [_vehicle, _unit, false]] call CBA_fnc_globalEvent;
}] call CBA_fnc_addClassEventHandler;

[QGVAR(driverHatch), {
    params ["_vehicle", "", "_isTurningOut"];

    // Locks at once: isTurnedOut changes only about a second after the event
    _vehicle setVariable [QGVAR(isTurningOut), _isTurningOut];
    if (_isTurningOut) then {
        [_vehicle] call FUNC(updateTurretLock);
    };

    private _finish = {
        params ["_vehicle"];
        _vehicle setVariable [QGVAR(isTurningOut), false];
        [_vehicle] call FUNC(updateTurretLock);
    };
    [{
        params ["", "_unit", "_isTurningOut"];
        isTurnedOut _unit isEqualTo _isTurningOut
    }, _finish, _this, HATCH_TIMEOUT, _finish] call CBA_fnc_waitUntilAndExecute;
}] call CBA_fnc_addEventHandler;
