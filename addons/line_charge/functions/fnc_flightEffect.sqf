#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Shows the rocket that pulls the charge out of the launcher, and the charge behind it. Runs on every client.
 *
 * Arguments:
 * 0: Launch position, ASL <ARRAY>
 * 1: Direction <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [getPosASL player, getDir player] call kolmiabv_line_charge_fnc_flightEffect
 *
 * Public: No
 */

params ["_from", "_dir"];

private _rocket = createSimpleObject [QPATHTOF(data\rocket.p3d), _from, true];
private _segments = [];
for "_i" from 1 to SEGMENT_COUNT do {
    private _segment = createSimpleObject [QPATHTOF(data\charge_segment.p3d), _from, true];
    _segment hideObject true;
    _segments pushBack _segment;
};

private _smoke = createVehicleLocal ["#particlesource", ASLToAGL _from, [], 0, "CAN_COLLIDE"];
_smoke setParticleClass "Missile5";
playSound3D ["A3\Sounds_F\weapons\Rockets\new_rocket_8.wss", objNull, false, _from, 5, 1, 800, 0, true];

[{
    params ["_args", "_handle"];
    _args params ["_rocket", "_segments", "_smoke", "_from", "_dir", "_start"];

    private _time = CBA_missionTime - _start;
    // Stays a moment longer, until the laid charge has arrived from the server
    if (_time >= FLIGHT_TIME + 0.3) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
        deleteVehicle _smoke;
        deleteVehicle _rocket;
        deleteVehicle _segments;
    };

    private _distance = FLIGHT_RANGE * ((_time / PULL_TIME) min 1);
    private _sunk = linearConversion [PULL_TIME * 0.6, FLIGHT_TIME, _time, 0, 1, true] ^ 2;

    private _front = [_from, _dir, _distance, _sunk] call FUNC(getFlightPoint);
    {
        private _rear = _distance - (_forEachIndex + 1) * SEGMENT_LENGTH;
        if (_rear < 0) exitWith {}; // Still in the launcher
        private _back = [_from, _dir, _rear, _sunk] call FUNC(getFlightPoint);
        private _forward = _back vectorFromTo _front;
        private _up = (_forward vectorCrossProduct [0, 0, 1]) vectorCrossProduct _forward;

        if (_forEachIndex isEqualTo 0) then {
            _rocket setPosASL _front;
            _rocket setVectorDirAndUp [_forward, _up];
        };
        _x setPosASL ((_front vectorAdd _back) vectorMultiply 0.5);
        _x setVectorDirAndUp [_forward, _up];
        _x hideObject false;
        _front = _back;
    } forEach _segments;

    if (_time < PULL_TIME) then {
        _smoke setPosASL getPosASL _rocket;
    } else {
        deleteVehicle _smoke;
    };
}, 0, [_rocket, _segments, _smoke, _from, _dir, CBA_missionTime]] call CBA_fnc_addPerFrameHandler;
