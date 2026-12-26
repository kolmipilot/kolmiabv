#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Shows the rocket that pulls the charge out. Runs on every client.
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

private _to = _from getPos [START_DISTANCE + SEGMENT_COUNT * SEGMENT_LENGTH, _dir];
_to set [2, getTerrainHeightASL _to];

private _smoke = createVehicleLocal ["#particlesource", ASLToAGL _from, [], 0, "CAN_COLLIDE"];
_smoke setParticleClass "Missile5";
playSound3D ["A3\Sounds_F\weapons\Rockets\new_rocket_8.wss", objNull, false, _from, 5, 1, 800, 0, true];

[{
    params ["_args", "_handle"];
    _args params ["_smoke", "_from", "_to", "_start"];

    private _progress = (CBA_missionTime - _start) / FLIGHT_TIME;
    if (_progress >= 1) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
        deleteVehicle _smoke;
    };

    private _position = vectorLinearConversion [0, 1, _progress, _from, _to];
    _position set [2, (_position select 2) + 25 * sin (180 * _progress)];
    _smoke setPosASL _position;
}, 0, [_smoke, _from, _to, CBA_missionTime]] call CBA_fnc_addPerFrameHandler;
