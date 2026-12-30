#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Makes ACE vehicle damage add up the damage of the parts in gradualHitpoints, as it does for a wheel. Without that it
 * leaves a turret or a gun at 0 or breaks it at once. Changes only the list of ACE for this type of vehicle, on this machine.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player] call kolmiabv_vehicle_fnc_setGradualHitpoints
 *
 * Public: No
 */

params ["_vehicle"];

private _types = missionNamespace getVariable "ace_vehicle_damage_vehicleClassesHitPointHash";
if (isNil "_types" || {!(_types isEqualType createHashMap)}) exitWith {};
private _hitpoints = _types getOrDefault [typeOf _vehicle, createHashMap];
if !(_hitpoints isEqualType createHashMap) exitWith {};
{
    private _hitpoint = toLowerANSI _x;
    // The first entry is the kind of part, the second the least damage that counts
    if (_hitpoint in _hitpoints && {(_hitpoints get _hitpoint) isEqualTypeParams ["", 0]}) then {
        _hitpoints set [_hitpoint, ["wheel", (_hitpoints get _hitpoint) select 1]];
    };
} forEach getArray (configOf _vehicle >> QGVAR(gradualHitpoints));
