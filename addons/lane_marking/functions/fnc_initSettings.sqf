#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Registers the lane marking's CBA settings.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call kolmiabv_lane_marking_fnc_initSettings
 *
 * Public: No
 */

private _category = [LELSTRING(Main,ModName), LLSTRING(DisplayName)];

[QGVAR(spacing), "SLIDER", [LLSTRING(Spacing), LLSTRING(Spacing_Tooltip)], _category, [5, 200, 10, 0], 1] call CBA_fnc_addSetting;
[QGVAR(supply), "SLIDER", [LLSTRING(Supply), LLSTRING(Supply_Tooltip)], _category, [2, 200, 40, 0], 1] call CBA_fnc_addSetting;
[QGVAR(showOnMap), "CHECKBOX", [LLSTRING(ShowOnMap), LLSTRING(ShowOnMap_Tooltip)], _category, false, 1] call CBA_fnc_addSetting;
