#include "script_component.hpp"

if (hasInterface) then {
    ["vehicle", {
        params ["", "_vehicle"];
        [_vehicle] call FUNC(startScreens);
    }, true] call CBA_fnc_addPlayerEventHandler;
};

["Tank", "fired", {
    params ["_vehicle", "_weapon"];
    if (_weapon isNotEqualTo "SmokeLauncher") exitWith {};
    // The ammunition is counted down one frame later
    [LINKFUNC(updateSmokeCaps), [_vehicle]] call CBA_fnc_execNextFrame;
}] call CBA_fnc_addClassEventHandler;

// Smoke goes where the turret points. The machine of the turret tells the others, so all see the same direction
["Tank", "fired", {
    params ["_vehicle", "_weapon"];
    if (_weapon isNotEqualTo "SmokeLauncher" || {!(_vehicle turretLocal [0])}) exitWith {};
    private _points = getArray (configOf _vehicle >> QGVAR(smokeDirection));
    if (_points isEqualTo []) exitWith {};
    (_points apply {_vehicle modelToWorldWorld (_vehicle selectionPosition [_x, "Memory"])}) params ["_from", "_to"];
    // Rounds left after this one tell which tubes have fired. After the last round they are 0, or already those of the next magazine
    private _salvos = count getArray (configOf _vehicle >> QGVAR(smokeCaps));
    private _salvo = (2 * _salvos - 1 - (weaponState [_vehicle, [0], _weapon] select 4)) mod _salvos;
    [QGVAR(fireSmoke), [_vehicle, _from getDir _to, _salvo]] call CBA_fnc_globalEvent;
}] call CBA_fnc_addClassEventHandler;

[QGVAR(fireSmoke), LINKFUNC(fireSmoke)] call CBA_fnc_addEventHandler;

if (hasInterface) then {
    [QGVAR(fireSmoke), LINKFUNC(ejectSmokeCaps)] call CBA_fnc_addEventHandler;
};

// The turret can go to another machine while tubes are empty
{
    ["Tank", _x, {
        params ["_vehicle"];
        [LINKFUNC(updateSmokeCaps), [_vehicle]] call CBA_fnc_execNextFrame;
    }] call CBA_fnc_addClassEventHandler;
} forEach ["getIn", "getOut", "seatSwitched", "local"];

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

// ACE vehicle damage breaks a turret or a gun at once or not at all. Its list of parts is the only place to change that. ACE
// fills it when the first vehicle of a type appears, also after this event
["CBA_settingsInitialized", {
    if !(missionNamespace getVariable ["ace_vehicle_damage_enabled", false]) exitWith {};
    ["Tank", "init", {
        params ["_vehicle"];
        if (getArray (configOf _vehicle >> QGVAR(gradualHitpoints)) isEqualTo []) exitWith {};
        [LINKFUNC(setGradualHitpoints), [_vehicle]] call CBA_fnc_execNextFrame;
        // ACE adds its own event one frame later, so this one comes first
        _vehicle addEventHandler ["HandleDamage", {
            params ["_vehicle", "_selection"];
            if (_selection isEqualTo "" && {local _vehicle}) then {
                [LINKFUNC(keepTurretDamage), [_vehicle, diag_frameNo]] call CBA_fnc_execNextFrame;
            };
            nil
        }];
    }, true, [], true] call CBA_fnc_addClassEventHandler;
}] call CBA_fnc_addEventHandler;
