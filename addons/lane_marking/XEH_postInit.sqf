#include "script_component.hpp"

if (isServer) then {
    [QGVAR(setEnabled), LINKFUNC(setEnabled)] call CBA_fnc_addEventHandler;
    [QGVAR(setSpacing), LINKFUNC(setSpacing)] call CBA_fnc_addEventHandler;
    [QGVAR(pickUp), LINKFUNC(pickUp)] call CBA_fnc_addEventHandler;
};

if (hasInterface) then {
    ["Tank", "init", {
        params ["_vehicle"];
        [_vehicle] call FUNC(addActions);
    }, true, [], true] call CBA_fnc_addClassEventHandler;
};
