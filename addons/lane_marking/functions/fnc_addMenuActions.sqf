#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Adds the lane marking actions to the action menu of the game, for use without ACE.
 * None of them can be set off without opening the menu first.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call kolmiabv_lane_marking_fnc_addMenuActions
 *
 * Public: No
 */

params ["_vehicle"];

{
    _x params ["_name", "_enable", "_condition"];
    _vehicle addAction [
        _name,
        {
            params ["_target", "_caller", "", "_enable"];
            [QGVAR(setEnabled), [_target, _caller, _enable]] call CBA_fnc_serverEvent;
        },
        _enable,
        1.3,
        false,
        true,
        "",
        _condition
    ];
} forEach [
    [LLSTRING(Start), true, QUOTE(!(_originalTarget getVariable [ARR_2(QQGVAR(enabled),false)]) && {[ARR_2(_originalTarget,_this)] call FUNC(canToggle)})],
    [LLSTRING(Stop), false, QUOTE(_originalTarget getVariable [ARR_2(QQGVAR(enabled),false)] && {[ARR_2(_originalTarget,_this)] call FUNC(canToggle)})]
];

// One entry for each choice. Only the one after the present spacing shows, and the menu stays open to go on to the next
{
    _vehicle addAction [
        format [LLSTRING(SetSpacing), _x],
        {
            params ["_target", "_caller", "", "_distance"];
            [QGVAR(setSpacing), [_target, _caller, _distance]] call CBA_fnc_serverEvent;
        },
        _x,
        1.2,
        false,
        false,
        "",
        format [QUOTE([_originalTarget] call FUNC(getNextSpacing) == %1 && {[ARR_2(_originalTarget,_this)] call FUNC(canToggle)}), _x]
    ];
} forEach SPACINGS;
