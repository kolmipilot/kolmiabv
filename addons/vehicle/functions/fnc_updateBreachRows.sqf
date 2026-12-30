#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Writes the state of the plow and the lane marking, shown on both screens.
 *
 * Arguments:
 * 0: Display of the screen <DISPLAY>
 * 1: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_display, vehicle player] call kolmiabv_vehicle_fnc_updateBreachRows
 *
 * Public: No
 */

params ["_display", "_vehicle"];

private _phase = _vehicle animationSourcePhase getText (configOf _vehicle >> QEGVAR(plow,animation));
private _damage = [_vehicle] call EFUNC(plow,getDamage);
private _plow = switch (true) do {
    case (_damage >= 0.99): {[LLSTRING(Broken), [COLOR_BAD]]};
    case (_phase > 0.95): {[LLSTRING(Raised), [COLOR_OK]]};
    case (_phase < 0.05): {[LLSTRING(Lowered), [COLOR_WARN]]};
    default {[LLSTRING(Moving), [COLOR_WARN]]};
};

private _dropped = _vehicle getVariable [QEGVAR(lane_marking,dropped), 0];
private _isLimited = EGVAR(lane_marking,supply) > 0;
private _left = EGVAR(lane_marking,supply) - _dropped; // Without a limit the row counts the markers that are out
private _isMarking = _vehicle getVariable [QEGVAR(lane_marking,enabled), false];
private _marking = [
    format ["%1  %2", [LLSTRING(Off), LLSTRING(On)] select _isMarking, [_dropped, _left] select _isLimited],
    [[[COLOR_OK], [COLOR_WARN]] select _isMarking, [COLOR_BAD]] select (_isLimited && {_left <= 0})
];

{
    _x params ["_idc", "_row"];
    _row params ["_text", "_color"];
    private _control = _display displayCtrl _idc;
    _control ctrlSetText _text;
    _control ctrlSetTextColor _color;
} forEach [[IDC_PLOW, _plow], [IDC_MARKING, _marking]];
