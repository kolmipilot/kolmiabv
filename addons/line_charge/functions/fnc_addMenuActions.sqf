#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Adds the line charge actions to the action menu of the game, for use without ACE.
 * None of them can be set off without opening the menu first. Firing and detonating are at the end of it.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [cursorObject] call kolmiabv_line_charge_fnc_addMenuActions
 *
 * Public: No
 */

params ["_vehicle"];

{
    _x params ["_name", "_priority", "_statement", "_condition"];
    _vehicle addAction [
        _name,
        {
            params ["_target", "_caller", "", "_statement"];
            // Actions run scheduled. In between, a second click could fire again
            [_statement, [_target, _caller]] call CBA_fnc_directCall;
        },
        _statement,
        _priority,
        false,
        true,
        "",
        _condition
    ];
} forEach [
    [
        LLSTRING(Arm),
        1.1,
        {[QGVAR(arm), _this + [true]] call CBA_fnc_serverEvent},
        QUOTE(!(_originalTarget getVariable [ARR_2(QQGVAR(armed),false)]) && {[ARR_2(_originalTarget,_this)] call FUNC(canFire)})
    ],
    [
        LLSTRING(Disarm),
        1.1,
        {[QGVAR(arm), _this + [false]] call CBA_fnc_serverEvent},
        QUOTE(_originalTarget getVariable [ARR_2(QQGVAR(armed),false)] && {[ARR_2(_originalTarget,_this)] call FUNC(canFire)})
    ],
    [
        LLSTRING(Fire),
        DANGEROUS_PRIORITY,
        LINKFUNC(launch),
        QUOTE([_originalTarget] call FUNC(isReady) && {[ARR_2(_originalTarget,_this)] call FUNC(canFire)})
    ],
    [
        LLSTRING(Detonate),
        DANGEROUS_PRIORITY,
        {[QGVAR(detonateCommand), _this] call CBA_fnc_serverEvent},
        QUOTE([ARR_2(_originalTarget,_this)] call FUNC(canDetonate))
    ]
];
