#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Keeps a hit in the turret out of the hull. ACE vehicle damage takes the damage to the whole vehicle for damage to the hull.
 * If the turret took most of the hit, that part and what splashed on parts of the hull are taken off the list of ACE. The damage to the
 * whole vehicle is added up here instead. Once the turret is broken and
 * the sum reaches TURRET_LOSS, the vehicle is destroyed.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 * 1: Frame of the hit <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player, diag_frameNo] call kolmiabv_vehicle_fnc_keepTurretDamage
 *
 * Public: No
 */

params ["_vehicle", "_frame"];

if (!alive _vehicle) exitWith {};

// ACE works through this list right after this function
private _hash = _vehicle getVariable "ace_vehicle_damage_hitHash";
if (isNil "_hash" || {!(_hash isEqualType createHashMap)}) exitWith {};
private _hits = _hash getOrDefault [_frame, []];
// Another version of ACE may keep something else there. Then its own rules apply
if (!(_hits isEqualType []) || {_hits findIf {!(_x isEqualTypeParams [objNull, "", 0, objNull, nil, 0, objNull, ""])} != -1}) exitWith {};
private _turret = 0;
private _others = 0;
{
    _x params ["", "_selection", "_damage", "", "", "_index", "", "_hitpoint"];
    if (_selection isNotEqualTo "") then {
        private _added = _damage - (_vehicle getHitIndex _index);
        switch (toLowerANSI _hitpoint) do {
            case "hitturret": {_turret = _turret max _added};
            case "hithull";
            case "hitengine";
            case "hitltrack";
            case "hitrtrack";
            case "hitplow": {_others = _others max _added};
        };
    };
} forEach _hits;
if (_turret <= _others) exitWith {};

private _turretDamage = _vehicle getHitPointDamage "HitTurret";
// Starts again after a repair
private _sum = [_vehicle getVariable [QGVAR(turretDamage), 0], 0] select (_turretDamage isEqualTo 0);
private _shooters = [objNull, objNull];
{
    _x params ["", "_selection", "_damage", "_source", "", "", "_instigator", "_hitpoint"];
    if (_selection isEqualTo "") then {
        _sum = _sum + (0 max (_damage - damage _vehicle));
        _shooters = [_source, _instigator];
    };
    if (_selection isEqualTo "" || {toLowerANSI _hitpoint in ["hithull", "hitengine", "hitfuel", "hitltrack", "hitrtrack"]}) then {
        _hits deleteAt _forEachIndex;
    };
} forEachReversed _hits;
_vehicle setVariable [QGVAR(turretDamage), _sum, true];

if (_turretDamage >= 1 && _sum >= TURRET_LOSS) then {
    ["ace_vehicle_damage_setDamage", [_vehicle, [1, true] + _shooters]] call CBA_fnc_serverEvent;
};
