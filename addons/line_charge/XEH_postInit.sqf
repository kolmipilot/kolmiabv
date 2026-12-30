#include "script_component.hpp"

// allowDamage only works where the mine is local
[QGVAR(protectMine), {
    params ["_mine", "_protect"];
    _mine allowDamage !_protect;
}] call CBA_fnc_addEventHandler;

if (isServer) then {
    [QGVAR(arm), LINKFUNC(setArmed)] call CBA_fnc_addEventHandler;
    [QGVAR(fire), LINKFUNC(fire)] call CBA_fnc_addEventHandler;
    [QGVAR(detonateCommand), LINKFUNC(detonateCommand)] call CBA_fnc_addEventHandler;

    [QGVAR(fuzeLit), {
        params ["_charge"];
        if (isNull _charge || {_charge getVariable [QGVAR(fuzeLit), false]}) exitWith {};
        _charge setVariable [QGVAR(fuzeLit), true, true];
        [LINKFUNC(detonate), [_charge], FUZE_TIME] call CBA_fnc_waitAndExecute;
    }] call CBA_fnc_addEventHandler;
};

if (hasInterface) then {
    [QGVAR(launched), LINKFUNC(flightEffect)] call CBA_fnc_addEventHandler;

    [QGVAR(misfired), {
        [LLSTRING(Misfired)] call CBA_fnc_notify;
    }] call CBA_fnc_addEventHandler;

    ["Tank", "init", {
        params ["_vehicle"];
        [_vehicle] call FUNC(addActions);
    }, true, [], true] call CBA_fnc_addClassEventHandler;

    if (!EGVAR(common,hasACE)) then {
        private _addAction = {
            params ["_charge"];
            _charge addAction [
                LLSTRING(LightFuze),
                {
                    params ["_target", "_caller"];
                    [_target, _caller] call FUNC(lightFuze);
                },
                nil,
                1.5,
                false,
                true,
                "",
                QUOTE(isNull objectParent _this && {!(_originalTarget getVariable [ARR_2(QQGVAR(fuzeLit),false)])}),
                4
            ];
        };
        [QGVAR(charge), "init", _addAction] call CBA_fnc_addClassEventHandler;
        // Those that were there before a late joiner. CBA does not go through objects of this kind again
        {
            [_x] call _addAction;
        } forEach allMissionObjects QGVAR(charge);
    };
};
