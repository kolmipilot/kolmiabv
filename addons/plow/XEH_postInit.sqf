#include "script_component.hpp"

if (isServer) then {
    [QGVAR(setLowered), LINKFUNC(setLowered)] call CBA_fnc_addEventHandler;

    [QGVAR(repaired), {
        params ["_vehicle", "_unit"];
        if (alive _vehicle && {alive _unit} && {_unit distance _vehicle < 15}) then {
            [QGVAR(changeDamage), [_vehicle, -1], _vehicle] call CBA_fnc_targetEvent;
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
[QGVAR(changeDamage), LINKFUNC(changeDamage)] call CBA_fnc_addEventHandler;
[QGVAR(limitSpeed), LINKFUNC(limitSpeed)] call CBA_fnc_addEventHandler;

// A new driver on another machine takes over the vehicle and has to limit its speed too
["Tank", "Local", {
    params ["_vehicle", "_isLocal"];
    if (_isLocal && {_vehicle getVariable [QGVAR(lowered), false]}) then {
        [_vehicle, true] call FUNC(limitSpeed);
    };
}] call CBA_fnc_addClassEventHandler;

if (hasInterface) then {
    [QGVAR(damaged), {
        params ["_damage"];
        private _text = if (_damage >= BROKEN_DAMAGE) then {
            LLSTRING(Broken)
        } else {
            format [LLSTRING(Damaged), round (_damage * 100), "%"]
        };
        [_text] call CBA_fnc_notify;
    }] call CBA_fnc_addEventHandler;

    ["Tank", "init", {
        params ["_vehicle"];
        [_vehicle] call FUNC(addActions);
    }, true, [], true] call CBA_fnc_addClassEventHandler;

    [
        [LELSTRING(Main,ModName), LLSTRING(DisplayName)],
        QGVAR(toggle),
        [LLSTRING(Toggle), LLSTRING(Toggle_Tooltip)],
        {
            private _unit = call CBA_fnc_currentUnit;
            private _vehicle = vehicle _unit;
            if !([_vehicle, _unit] call FUNC(canToggle)) exitWith {false};
            [_vehicle, _unit] call FUNC(toggle);
            true
        },
        "",
        [0, [false, false, false]]
    ] call CBA_fnc_addKeybind;
};
