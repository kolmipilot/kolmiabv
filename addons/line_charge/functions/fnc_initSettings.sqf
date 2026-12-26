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
[QGVAR(clearObstacles), "CHECKBOX", [LLSTRING(ClearObstacles), LLSTRING(ClearObstacles_Tooltip)], _category, true, 1] call CBA_fnc_addSetting;
[QGVAR(obstacleRange), "SLIDER", [LLSTRING(ObstacleRange), LLSTRING(ObstacleRange_Tooltip)], _category, [1, 20, 6, 0], 1] call CBA_fnc_addSetting;
[
    QGVAR(obstacleList),
    "EDITBOX",
    [LLSTRING(ObstacleList), LLSTRING(ObstacleList_Tooltip)],
    _category,
    "Wire, ACE_ConcertinaWire, Land_Razorwire_F",
    1,
    {
        params ["_value"];
        GVAR(obstacleTypes) = (_value splitString "[](),'"" ") select {isClass (configFile >> "CfgVehicles" >> _x)};
    }
] call CBA_fnc_addSetting;
