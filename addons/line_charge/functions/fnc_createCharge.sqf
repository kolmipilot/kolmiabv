#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Lays a line charge on the ground. Runs on the server.
 *
 * Arguments:
 * 0: Launch position, ASL <ARRAY>
 * 1: Direction <NUMBER>
 *
 * Return Value:
 * Near end of the charge <OBJECT>
 *
 * Example:
 * [getPosASL player, getDir player] call kolmiabv_line_charge_fnc_createCharge
 *
 * Public: No
 */

params ["_from", "_dir"];

private _positions = [];
for "_i" from 0 to SEGMENT_COUNT do {
    private _position = _from getPos [START_DISTANCE + _i * SEGMENT_LENGTH, _dir];
    _position set [2, getTerrainHeightASL _position];
    _positions pushBack _position;
};

private _charge = createVehicle [QGVAR(charge), [0, 0, 0], [], 0, "CAN_COLLIDE"];
private _segments = [];

for "_i" from 0 to SEGMENT_COUNT - 1 do {
    private _start = _positions select _i;
    private _end = _positions select (_i + 1);
    private _center = (_start vectorAdd _end) vectorMultiply 0.5;
    private _forward = _start vectorFromTo _end;
    private _up = (_forward vectorCrossProduct [0, 0, 1]) vectorCrossProduct _forward;

    private _segment = _charge;
    if (_i > 0) then {
        _segment = createSimpleObject [QPATHTOF(data\charge_segment.p3d), _center];
        _segments pushBack _segment;
    };
    _segment setPosASL _center;
    _segment setVectorDirAndUp [_forward, _up];
};

_charge setVariable [QGVAR(segments), _segments];
_charge setVariable [QGVAR(positions), _positions];
_charge setVariable [QGVAR(dir), _dir];
_charge setVariable [QGVAR(landed), CBA_missionTime, true];
_charge
