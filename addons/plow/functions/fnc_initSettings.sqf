#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Registers the plow's CBA settings.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call kolmiabv_plow_fnc_initSettings
 *
 * Public: No
 */

private _category = [LELSTRING(Main,ModName), LLSTRING(DisplayName)];

[QGVAR(maxSpeed), "SLIDER", [LLSTRING(MaxSpeed), LLSTRING(MaxSpeed_Tooltip)], _category, [5, 40, 12, 0], 1] call CBA_fnc_addSetting;
[QGVAR(detonationChance), "SLIDER", [LLSTRING(DetonationChance), LLSTRING(DetonationChance_Tooltip)], _category, [0, 1, 0.1, 0, true], 1] call CBA_fnc_addSetting;
[QGVAR(maxHits), "SLIDER", [LLSTRING(MaxHits), LLSTRING(MaxHits_Tooltip)], _category, [1, 20, 5, 0], 1] call CBA_fnc_addSetting;
