#include "script_component.hpp"

if (isServer) then {
    [QGVAR(setLowered), LINKFUNC(setLowered)] call CBA_fnc_addEventHandler;

    [QGVAR(repaired), {
        params ["_vehicle", "_unit"];
        if (alive _vehicle && {alive _unit} && {_unit distance _vehicle < 15}) then {
            _vehicle setVariable [QGVAR(hits), 0, true];
        };
    }] call CBA_fnc_addEventHandler;
};

// Charges only react to triggerAmmo on the machine that owns them
[QGVAR(detonate), {
    params ["_charge"];
    if (local _charge) then {
        triggerAmmo _charge;
    };
}] call CBA_fnc_addEventHandler;

// Raised where the vehicle is local
[QGVAR(limitSpeed), LINKFUNC(limitSpeed)] call CBA_fnc_addEventHandler;

// A new driver on another machine takes over the vehicle and has to limit its speed too
["Tank", "Local", {
    params ["_vehicle", "_isLocal"];
    if (_isLocal && {_vehicle getVariable [QGVAR(lowered), false]}) then {
        [_vehicle, true] call FUNC(limitSpeed);
    };
}] call CBA_fnc_addClassEventHandler;

if (hasInterface) then {
    ["Tank", "init", {
        params ["_vehicle"];
        [_vehicle] call FUNC(addActions);
    }, true, [], true] call CBA_fnc_addClassEventHandler;

    [
        [LELSTRING(Main,ModName), LLSTRING(DisplayName)],
        QGVAR(toggle),
        [LLSTRING(Toggle), LLSTRING(Toggle_Tooltip)],
        {
            private _vehicle = vehicle ACE_player;
            if !([_vehicle, ACE_player] call FUNC(canToggle)) exitWith {false};
            [_vehicle, ACE_player] call FUNC(toggle);
            true
        },
        "",
        [0, [false, false, false]]
    ] call CBA_fnc_addKeybind;
};
