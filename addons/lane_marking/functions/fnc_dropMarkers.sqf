#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Drops one marker on each side of the vehicle. Runs on the server.
 *
 * Arguments:
 * 0: Vehicle <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [vehicle player] call kolmiabv_lane_marking_fnc_dropMarkers
 *
 * Public: No
 */

params ["_vehicle"];

private _dropped = _vehicle getVariable [QGVAR(dropped), 0];
private _isLimited = GVAR(supply) > 0;
{
    if (_isLimited && {_dropped >= GVAR(supply)}) exitWith {};

    private _position = _vehicle modelToWorld (_vehicle selectionPosition [_x, "Memory"]);
    _position set [2, 0];

    private _marker = createVehicle [QGVAR(marker), _position, [], 0, "CAN_COLLIDE"];
    // Flags wave away from the lane
    _marker setDir (getDir _vehicle + ([180, 0] select (_vehicle worldToModel _position select 0 > 0)));
    _marker setVectorUp surfaceNormal _position;
    _dropped = _dropped + 1;

    if (GVAR(showOnMap)) then {
        private _mapMarker = createMarker [format ["%1_%2", QGVAR(marker), _marker call BIS_fnc_netId], _position];
        _mapMarker setMarkerTypeLocal "mil_dot";
        _mapMarker setMarkerSizeLocal [0.5, 0.5];
        _mapMarker setMarkerColor "ColorGreen";
        _marker setVariable [QGVAR(mapMarker), _mapMarker];
    };
} forEach getArray (configOf _vehicle >> QGVAR(points));

_vehicle setVariable [QGVAR(lastPosition), getPosASL _vehicle];
_vehicle setVariable [QGVAR(dropped), _dropped, true];

if (_isLimited && {_dropped >= GVAR(supply)}) then {
    _vehicle setVariable [QGVAR(enabled), false, true];
};
