#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Shows a progress bar: that of ACE if it is loaded, otherwise that of CBA.
 *
 * Arguments:
 * 0: Title <STRING>
 * 1: Time in seconds <NUMBER>
 * 2: Arguments, passed to the code as first element <ANY>
 * 3: Code on success <CODE>
 * 4: Condition, the bar closes when it is false <CODE>
 *
 * Return Value:
 * None
 *
 * Example:
 * ["Repairing...", 5, [player], {hint "Done"}, {alive player}] call kolmiabv_common_fnc_progressBar
 *
 * Public: No
 */

params ["_title", "_time", "_args", "_onSuccess", "_condition"];

if (GVAR(hasACE)) exitWith {
    [_time, _args, _onSuccess, {}, _title, _condition] call ace_common_fnc_progressBar;
};

[_title, _time, _condition, _onSuccess, {}, _args] call CBA_fnc_progressBar;
