// Menu test. Run it before every release, with ACE and without: hemtt launch menu_test and hemtt launch menu_test_no_ace, then Play.
// It takes about 1.5 minutes. The player takes each seat and uses every function of the vehicle from its menu: the interaction
// menu of ACE, or the action menu of the game if ACE is not loaded. All cases have to pass

T_results = [];
T_ace = isClass (configFile >> "CfgPatches" >> "ace_interact_menu");

T_check = {
    params ["_name", "_passed"];
    T_results pushBack [_name, _passed];
    diag_log text format ["menu_test: %1 %2", ["FAILED", "passed"] select _passed, _name];
    systemChat format ["%1: %2", _name, ["FAILED", "passed"] select _passed];
};

// Finds an action by its key in the stringtable. ACE has one entry where the action menu has two
T_find = {
    params ["_object", "_key"];
    if (!T_ace) exitWith {
        private _title = format [localize ("STR_KOLMIABV_" + _key), 20];
        private _ids = (actionIDs _object) select {(_object actionParams _x) # 0 isEqualTo _title};
        if (_ids isEqualTo []) exitWith {[]};
        private _action = _object actionParams (_ids # 0);
        [_ids # 0, _action # 7, _action # 3]
    };
    private _name = "kolmiabv_" + (switch (_key) do {
        case "Plow_Lower";
        case "Plow_Raise": {"plow_toggle"};
        case "Plow_Repair": {"plow_repair"};
        case "Lane_Marking_Start";
        case "Lane_Marking_Stop": {"lane_marking_toggle"};
        case "Lane_Marking_SetSpacing": {"lane_marking_spacing_20"};
        case "Lane_Marking_PickUp": {"lane_marking_pickUp"};
        case "Line_Charge_Arm": {"line_charge_arm"};
        case "Line_Charge_Disarm": {"line_charge_disarm"};
        case "Line_Charge_Fire": {"line_charge_fire"};
        case "Line_Charge_Detonate": {"line_charge_detonate"};
        case "Line_Charge_LightFuze": {"line_charge_lightFuze"};
    });
    private _found = [];
    private _search = {
        {
            _x params ["_action", "_children"];
            if (_action # 0 isEqualTo _name) then {_found = _action};
            (_children select {_x isEqualType []}) call _search;
        } forEach _this;
    };
    {_x call _search} forEach [
        _object getVariable ["ace_interact_menu_selfActions", []],
        _object getVariable ["ace_interact_menu_actions", []],
        ace_interact_menu_ActNamespace getOrDefault [typeOf _object, []]
    ];
    _found
};

T_can = {
    params ["_object", "_key"];
    private _action = [_object, _key] call T_find;
    if (_action isEqualTo []) exitWith {false};
    private _target = _object;
    if (T_ace) exitWith {
        private _player = player;
        [_object, player, _action # 6] call (_action # 4)
    };
    private _originalTarget = _object;
    player call compile (_action # 1)
};

// Without ACE this runs the action itself, as a click in the menu does
T_run = {
    params ["_object", "_key"];
    private _action = [_object, _key] call T_find;
    if (_action isEqualTo []) exitWith {diag_log text format ["menu_test: no action %1", _key]};
    if (T_ace) then {
        private _target = _object;
        private _player = player;
        [{params ["_args", "_code"]; _args call _code}, [[_object, player, _action # 6], _action # 3]] call CBA_fnc_directCall;
    } else {
        player action ["User", _object, _action # 0];
    };
};

T_wait = {
    params ["_condition", "_time"];
    private _end = time + _time;
    waitUntil {sleep 0.1; time > _end || _condition};
    call _condition
};

T_seat = {
    params ["_seat"];
    waitUntil {
        moveOut player;
        sleep 0.2;
        if (_seat isEqualTo "driver") then {player moveInDriver T_vehicle} else {player moveInTurret [T_vehicle, [0]]};
        sleep 0.3;
        vehicle player isEqualTo T_vehicle
    };
};

// Whether the game asks for the actions of the object while the player looks at it. It is held in front of the eyes for that,
// because a script cannot make the player look down
T_looksAt = {
    params ["_object", "_height"];
    private _position = getPosASL _object;
    if (_height > 0) then {
        private _way = vectorDir player;
        _object setDir (getDir player + 90);
        _object setPosASL (eyePos player vectorAdd [1.5 * (_way # 0), 1.5 * (_way # 1), -_height]);
    } else {
        player setDir (player getDir _object);
    };
    T_asked = 0;
    private _id = _object addAction ["test", {}, nil, 0, false, true, "", "T_asked = T_asked + 1; false", 10];
    sleep 1;
    _object removeAction _id;
    if (_height > 0) then {_object setPosASL _position};
    T_asked > 0
};

[] spawn {
    waitUntil {!isNull player && time > 1};
    T_vehicle = createVehicle ["kolmiabv_abv", [2000, 2000, 0], [], 0, "CAN_COLLIDE"];
    T_vehicle setDir 0;
    player allowDamage false;
    sleep 2;

    if (T_ace) then {
        ["no entries in the action menu with ACE", actionIDs T_vehicle isEqualTo []] call T_check;
    } else {
        private _priorities = (actionIDs T_vehicle) apply {(T_vehicle actionParams _x) # 3};
        private _dangerous = ["Line_Charge_Fire", "Line_Charge_Detonate"] apply {([T_vehicle, _x] call T_find) param [2, 0]};
        ["fire and detonate stand below all others and below 0", selectMax _dangerous < 0 && selectMin (_priorities - _dangerous) > 0] call T_check;
    };

    {
        _x params ["_seat", "_isCommander"];
        [_seat] call T_seat;
        [_seat + ": plow can be lowered", [T_vehicle, "Plow_Lower"] call T_can && (T_ace || !([T_vehicle, "Plow_Raise"] call T_can))] call T_check;
        [T_vehicle, "Plow_Lower"] call T_run;
        [_seat + ": lowers the plow", [{T_vehicle getVariable ["kolmiabv_plow_lowered", false]}, 2] call T_wait] call T_check;
        [T_vehicle, "Plow_Raise"] call T_run;
        [_seat + ": raises the plow", [{!(T_vehicle getVariable ["kolmiabv_plow_lowered", false])}, 2] call T_wait] call T_check;

        // The key goes the same way with ACE and without
        private _key = ["kolmipilot's Assault Breacher Vehicle", "kolmiabv_plow_toggle"] call CBA_fnc_getKeybind;
        [] call (_key # 3);
        [_seat + ": the key lowers the plow", [{T_vehicle getVariable ["kolmiabv_plow_lowered", false]}, 2] call T_wait] call T_check;
        [] call (_key # 3);
        [{!(T_vehicle getVariable ["kolmiabv_plow_lowered", false])}, 2] call T_wait;

        T_vehicle setVariable ["kolmiabv_lane_marking_spacing", 10, true];
        [T_vehicle, "Lane_Marking_SetSpacing"] call T_run;
        [_seat + ": sets the spacing to 20 m", [{T_vehicle getVariable ["kolmiabv_lane_marking_spacing", 0] == 20}, 2] call T_wait] call T_check;
        [T_vehicle, "Lane_Marking_Start"] call T_run;
        [_seat + ": starts the marking", [{T_vehicle getVariable ["kolmiabv_lane_marking_enabled", false]}, 2] call T_wait] call T_check;
        if (_isCommander) then {[{count allMissionObjects "kolmiabv_lane_marking_marker" > 0}, 8] call T_wait};
        [T_vehicle, "Lane_Marking_Stop"] call T_run;
        [_seat + ": stops the marking", [{!(T_vehicle getVariable ["kolmiabv_lane_marking_enabled", false])}, 2] call T_wait] call T_check;

        [_seat + ": launcher only for the commander", ([T_vehicle, "Line_Charge_Arm"] call T_can) isEqualTo _isCommander] call T_check;
        [_seat + ": no firing before the launcher is ready", !([T_vehicle, "Line_Charge_Fire"] call T_can) && !([T_vehicle, "Line_Charge_Detonate"] call T_can)] call T_check;
    } forEach [["driver", false], ["commander", true]];

    [T_vehicle, "Line_Charge_Arm"] call T_run;
    ["prepares the launcher", [{T_vehicle getVariable ["kolmiabv_line_charge_armed", false]}, 2] call T_wait && [T_vehicle, "Line_Charge_Disarm"] call T_can] call T_check;
    [T_vehicle, "Line_Charge_Disarm"] call T_run;
    ["closes the launcher", [{!(T_vehicle getVariable ["kolmiabv_line_charge_armed", false])}, 2] call T_wait] call T_check;

    // The first charge goes off, the second is a dud
    {
        kolmiabv_line_charge_misfireChance = _x;
        [T_vehicle, "Line_Charge_Arm"] call T_run;
        [{[T_vehicle, "Line_Charge_Fire"] call T_can}, 10] call T_wait;
        private _loaded = count ([T_vehicle] call kolmiabv_line_charge_fnc_getLoaded);
        [T_vehicle, "Line_Charge_Fire"] call T_run;
        [format ["fires charge %1", _forEachIndex + 1], [{!isNull (T_vehicle getVariable ["kolmiabv_line_charge_charge", objNull])}, 8] call T_wait && count ([T_vehicle] call kolmiabv_line_charge_fnc_getLoaded) == _loaded - 1] call T_check;
        T_charge = T_vehicle getVariable ["kolmiabv_line_charge_charge", objNull];
        [{[T_vehicle, "Line_Charge_Detonate"] call T_can}, 6] call T_wait;
        [T_vehicle, "Line_Charge_Detonate"] call T_run;
        if (_x == 0) then {
            ["detonates the charge", [{isNull T_charge}, 5] call T_wait] call T_check;
        } else {
            sleep 2;
            ["the dud stays", !isNull T_charge && isNull (T_vehicle getVariable ["kolmiabv_line_charge_charge", objNull])] call T_check;
        };
    } forEach [0, 1];

    moveOut player;
    sleep 1;
    player setPosATL (T_charge getPos [1.5, 90]);
    if (!T_ace) then {["the game shows the action of the charge", [T_charge, 0.04] call T_looksAt] call T_check};
    [T_charge, "Line_Charge_LightFuze"] call T_run;
    ["lights the fuze", [{T_charge getVariable ["kolmiabv_line_charge_fuzeLit", false]}, 8] call T_wait] call T_check;

    private _marker = (allMissionObjects "kolmiabv_lane_marking_marker") # 0;
    player setPosATL (_marker getPos [1.5, 180]);
    if (!T_ace) then {["the game shows the action of the marker", [_marker, 0.6] call T_looksAt] call T_check};
    [_marker, "Lane_Marking_PickUp"] call T_run;
    sleep 1;
    ["picks up a marker", isNull _marker] call T_check;

    T_vehicle setHitPointDamage ["HitPlow", 0.6];
    private _beside = T_vehicle modelToWorld [3.5, 4, 0];
    player setPosATL [_beside # 0, _beside # 1, 0];
    if (!T_ace) then {["the game shows the actions of the vehicle", [T_vehicle, 0] call T_looksAt] call T_check};
    player removeItems "ToolKit";
    private _without = [T_vehicle, "Plow_Repair"] call T_can;
    player addBackpack "B_Kitbag_mcamo";
    player addItemToBackpack "ToolKit";
    ["repair of the plow only with a toolkit", !_without && [T_vehicle, "Plow_Repair"] call T_can] call T_check;
    [T_vehicle, "Plow_Repair"] call T_run;
    ["repairs the plow", [{T_vehicle getHitPointDamage "HitPlow" == 0}, 34] call T_wait && !([T_vehicle, "Plow_Repair"] call T_can)] call T_check;

    private _failed = T_results select {!(_x # 1)};
    private _text = format ["menu_test: %1 of %2 passed, %3", count T_results - count _failed, count T_results, ["without ACE", "with ACE"] select T_ace];
    diag_log text _text;
    hint ([_text] + (_failed apply {"FAILED: " + _x # 0}) joinString "\n");
    diag_log text "ABVT DONE";
};
