#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Keeps the turret pointing forward while the driver is turned out, and frees it again otherwise. The hatch of the
 * driver is under the front of the turret. The cupola with the M2 still turns. Runs on every machine, because the
 * limits count where the turret is local.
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
    _limits set [0, -CUPOLA_TURN];
    _limits set [1, CUPOLA_TURN];
};

_vehicle setTurretLimits ([[0]] + _limits);

// The model does the rest, and its animations go to all machines
if (!local _vehicle || {_lock isEqualTo (_vehicle animationSourcePhase "turret_lock" > 0.5)}) exitWith {};

// The turret changes its angle at once with the lock. The offset hides that, and then runs out. It adds to what is
// left of the last one, in case the driver changes his mind while the turret still moves
private _turn = -0.5 max ((_vehicle animationSourcePhase "commander_turret") / pi) min 0.5;
_vehicle animateSource ["turret_lock", parseNumber _lock, true];
_vehicle animateSource ["turret_swing", (_vehicle animationSourcePhase "turret_swing") + ([-_turn, _turn] select _lock), true];
[{_this animateSource ["turret_swing", 0.5]}, _vehicle] call CBA_fnc_execNextFrame;
