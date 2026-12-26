#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Sets off a laid charge, one explosion after another along the line. Runs on the server.
 * The explosions alone would set off every mine nearby, so mines that are to stay are protected meanwhile.
 *
 * Arguments:
 * 0: Near end of the charge <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_charge] call kolmiabv_line_charge_fnc_detonate
 *
 * Public: No
 */

params ["_charge"];

if (isNull _charge) exitWith {};

private _positions = _charge getVariable [QGVAR(positions), []];
private _dir = _charge getVariable [QGVAR(dir), 0];
deleteVehicle (_charge getVariable [QGVAR(segments), []]);
deleteVehicle _charge;

private _near = [];
private _cleared = [];
for "_i" from 0 to count _positions - 2 do {
    private _center = ((_positions select _i) vectorAdd (_positions select (_i + 1))) vectorMultiply 0.5;
    private _centerAGL = ASLToAGL _center;
    private _mines = [_centerAGL, LANE_HALF_WIDTH, SEGMENT_LENGTH / 2, _dir] call EFUNC(common,getMinesInBox);
    _mines = _mines select {random 1 < GVAR(clearChance)};
    _cleared append _mines;
    _near append ([_centerAGL, BLAST_REACH, BLAST_REACH, _dir] call EFUNC(common,getMinesInBox));
    [LINKFUNC(clearLane), [_center, _mines], PROTECT_LEAD + _i * DETONATION_STEP] call CBA_fnc_waitAndExecute;
};

private _spared = (_near arrayIntersect _near) - _cleared;
_spared = _spared select {isDamageAllowed _x};
{
    [QGVAR(protectMine), [_x, true], _x] call CBA_fnc_targetEvent;
} forEach _spared;

[{
    {
        if (!isNull _x) then {
            [QGVAR(protectMine), [_x, false], _x] call CBA_fnc_targetEvent;
        };
    } forEach _this;
}, _spared, PROTECT_LEAD + count _positions * DETONATION_STEP + PROTECT_TAIL] call CBA_fnc_waitAndExecute;
