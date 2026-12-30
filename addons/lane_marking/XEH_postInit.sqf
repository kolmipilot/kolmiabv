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

    if (!EGVAR(common,hasACE)) then {
        private _addAction = {
            params ["_marker"];
            _marker addAction [
                LLSTRING(PickUp),
                {
                    params ["_target"];
                    [QGVAR(pickUp), [_target]] call CBA_fnc_serverEvent;
                },
                nil,
                1.5,
                false,
                true,
                "",
                "isNull objectParent _this",
                3
            ];
        };
        [QGVAR(marker), "init", _addAction] call CBA_fnc_addClassEventHandler;
        // Those that were there before a late joiner. CBA does not go through objects of this kind again
        {
            [_x] call _addAction;
        } forEach allMissionObjects QGVAR(marker);
    };
};
