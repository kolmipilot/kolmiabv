#include "script_component.hpp"

if (hasInterface) then {
    ["vehicle", {
        params ["", "_vehicle"];
        [_vehicle] call FUNC(startScreens);
    }, true] call CBA_fnc_addPlayerEventHandler;
};
