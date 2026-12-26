#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Registers the line charge's CBA settings.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call kolmiabv_line_charge_fnc_initSettings
 *
 * Public: No
 */

private _category = [LELSTRING(Main,ModName), LLSTRING(DisplayName)];

[QGVAR(clearChance), "SLIDER", [LLSTRING(ClearChance), LLSTRING(ClearChance_Tooltip)], _category, [0, 1, 0.9, 0, true], 1] call CBA_fnc_addSetting;
[QGVAR(misfireChance), "SLIDER", [LLSTRING(MisfireChance), LLSTRING(MisfireChance_Tooltip)], _category, [0, 1, 0, 0, true], 1] call CBA_fnc_addSetting;
