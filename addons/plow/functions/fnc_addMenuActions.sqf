#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Adds the plow actions to the action menu of the game, for use without ACE.
 * None of them can be set off without opening the menu first.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call kolmiabv_plow_fnc_addMenuActions
 *
 * Public: No
 */

params ["_vehicle"];

{
    _x params ["_name", "_priority", "_condition"];
    _vehicle addAction [
        _name,
        {
            params ["_target", "_caller"];
            [_target, _caller] call FUNC(toggle);
        },
        nil,
        _priority,
        false,
        true,
        "",
        _condition
    ];
} forEach [
    [LLSTRING(Lower), 1.4, QUOTE(!(_originalTarget getVariable [ARR_2(QQGVAR(lowered),false)]) && {[ARR_2(_originalTarget,_this)] call FUNC(canToggle)})],
    [LLSTRING(Raise), 1.4, QUOTE(_originalTarget getVariable [ARR_2(QQGVAR(lowered),false)] && {[ARR_2(_originalTarget,_this)] call FUNC(canToggle)})]
];

_vehicle addAction [
    LLSTRING(Repair),
    {
        params ["_target", "_caller"];
        [_target, _caller] call FUNC(repair);
    },
    nil,
    1.4,
    false,
    true,
    "",
    QUOTE(isNull objectParent _this && {[ARR_2(_originalTarget,_this)] call FUNC(canRepair)}),
    REPAIR_REACH
];
