#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Keeps the turret pointing forward while the driver is turned out, and frees it again otherwise. The hatch of the
 * driver is under the front of the turret. Runs on every machine, because the limits count where the turret is local.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player] call kolmiabv_vehicle_fnc_updateTurretLock
 *
 * Public: No
 */

params ["_vehicle"];

if (!alive _vehicle) exitWith {};

private _driver = driver _vehicle;
private _lock = alive _driver && {_vehicle getVariable [QGVAR(isTurningOut), false] || {isTurnedOut _driver}};
private _config = [_vehicle, [0]] call CBA_fnc_getTurret;
private _limits = ["minTurn", "maxTurn", "minElev", "maxElev"] apply {getNumber (_config >> _x)};
if (_lock) then {
    _limits set [0, 0];
    _limits set [1, 0];
};

_vehicle setTurretLimits ([[0]] + _limits);

// The game only moves a turret that has somebody in it, so a hidden agent takes an empty seat until the turret
// is forward and the other machines have been told
if (
    !_lock
    || {!isNull (_vehicle turretUnit [0])}
    || {!(_vehicle turretLocal [0])}
    || {abs (_vehicle animationSourcePhase getText (_config >> "animationSourceBody")) < 0.01}
) exitWith {};

private _agent = createAgent [getText (configOf _vehicle >> "crew"), [0, 0, 0], [], 0, "NONE"];
_agent hideObjectGlobal true;
_agent moveInTurret [_vehicle, [0]];
[{deleteVehicle _this}, _agent, SEAT_TIME] call CBA_fnc_waitAndExecute;
