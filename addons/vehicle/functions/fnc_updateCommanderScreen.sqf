#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Writes the current values on the commander's status screen.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player] call kolmiabv_vehicle_fnc_updateCommanderScreen
 *
 * Public: No
 */

params ["_vehicle"];

private _display = uiNamespace getVariable [QGVAR(commanderScreen), displayNull];
if (isNull _display) exitWith {};

private _loaded = [_vehicle] call EFUNC(line_charge,getLoaded);
private _isArmed = _vehicle getVariable [QEGVAR(line_charge,armed), false];

private _rows = [];
{
    _rows pushBack [_x, switch (true) do {
        case !(_forEachIndex in _loaded): {[LLSTRING(Empty), [COLOR_BAD]]};
        case (_isArmed && _forEachIndex isEqualTo (_loaded select 0)): {[LLSTRING(Armed), [COLOR_WARN]]};
        default {[LLSTRING(Loaded), [COLOR_OK]]};
    }];
} forEach [IDC_LAUNCHER_L, IDC_LAUNCHER_R];

private _charge = _vehicle getVariable [QEGVAR(line_charge,charge), objNull];
_rows pushBack [IDC_CHARGE, switch (true) do {
    case (_vehicle getVariable [QEGVAR(line_charge,inFlight), false]): {[LLSTRING(InFlight), [COLOR_WARN]]};
    case (!isNull _charge): {[LLSTRING(Laid), [COLOR_BAD]]};
    default {[LLSTRING(None), [COLOR_OK]]};
}];

private _rounds = 0;
private _smoke = 0;
{
    _x params ["_magazine", "", "_count"];
    if (_magazine isKindOf ["SmokeLauncherMag", configFile >> "CfgMagazines"]) then {
        _smoke = _smoke + _count;
    };
    if (_magazine isKindOf ["100Rnd_127x99_mag", configFile >> "CfgMagazines"]) then {
        _rounds = _rounds + _count;
    };
} forEach (magazinesAllTurrets _vehicle);
_rows pushBack [IDC_AMMO, [str _rounds, [[COLOR_OK], [COLOR_BAD]] select (_rounds isEqualTo 0)]];
_rows pushBack [IDC_SMOKE, [str _smoke, [[COLOR_OK], [COLOR_BAD]] select (_smoke isEqualTo 0)]];

(getAllHitPointsDamage _vehicle) params [["_names", []], "", ["_damages", []]];
private _era = [];
{
    if ((toLowerANSI _x) find "hitera_" isEqualTo 0) then {_era pushBack (_damages select _forEachIndex)};
} forEach _names;
private _whole = {_x < 0.9} count _era;
_rows pushBack [IDC_ERA, [format ["%1 / %2", _whole, count _era], [[COLOR_OK], [COLOR_WARN]] select (_whole < count _era)]];

private _azimuth = [round (-90 max -deg (_vehicle animationSourcePhase "commander_turret") min 90), 0] select (_vehicle animationSourcePhase "turret_lock" > 0.5); // The source is positive to the left
_rows pushBack [IDC_TURRET, [format ["%1°", _azimuth], [COLOR_OK]]];

{
    _x params ["_idc", "_row"];
    _row params ["_text", "_color"];
    private _control = _display displayCtrl _idc;
    _control ctrlSetText _text;
    _control ctrlSetTextColor _color;
} forEach _rows;

[_display, _vehicle] call FUNC(updateBreachRows);
displayUpdate _display;
