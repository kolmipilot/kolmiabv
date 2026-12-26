#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Checks whether the next line charge can leave: armed, and its launcher fully open.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * Ready <BOOL>
 *
 * Example:
 * [vehicle player] call kolmiabv_line_charge_fnc_isReady
 *
 * Public: No
 */

params [["_vehicle", objNull, [objNull]]];

if (!(_vehicle getVariable [QGVAR(armed), false])) exitWith {false};

private _loaded = [_vehicle] call FUNC(getLoaded);
if (_loaded isEqualTo []) exitWith {false};

private _hatches = getArray (configOf _vehicle >> QGVAR(hatches));
private _index = _loaded select 0;
_index >= count _hatches || {_vehicle animationSourcePhase (_hatches select _index) > 0.99}
