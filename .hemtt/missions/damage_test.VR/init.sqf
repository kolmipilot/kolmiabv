// Damage test. Run it before every release: hemtt launch damage_test, then Play. It takes about 1 minute
// Soldiers fire their launchers at the vehicle, and anti-tank mines go off at it. The result is what the crew sees, so run
// it with ACE vehicle damage on and off. A case fails if parts far from the hit break, and also if a hit leaves no mark

T_results = [];
T_parts = ["HitHull", "HitEngine", "HitFuel", "HitLTrack", "HitRTrack", "HitTurret", "HitGun", "HitPlow"];

T_state = {
    params ["_vehicle"];
    T_parts apply {_vehicle getHitPointDamage _x}
};

T_spawn = {
    params ["_place", "_armour"];
    private _position = [2000 + 100 * (_place % 5), 2000 + 120 * floor (_place / 5), 0.05];
    private _vehicle = createVehicle ["kolmiabv_abv", _position, [], 0, "CAN_COLLIDE"];
    _vehicle setDir 0;
    _vehicle setPosATL _position;
    _vehicle allowCrewInImmobile true;
    private _group = createGroup [west, true];
    private _crew = [0, 1] apply {_group createUnit ["B_crew_F", [1900, 1900, 0], [], 0, "NONE"]};
    {_x disableAI "ALL"} forEach _crew;
    (_crew # 0) moveInDriver _vehicle;
    (_crew # 1) moveInTurret [_vehicle, [0]];
    if (!_armour) then {
        {
            if ("era" in toLower _x) then {_vehicle setHitPointDamage [_x, 1]};
        } forEach (getAllHitPointsDamage _vehicle # 0);
    };
    _vehicle setVariable ["T_most", 0];
    _vehicle setVariable ["T_crew", _crew];
    _vehicle addEventHandler ["HandleDamage", {
        params ["_vehicle", "", "_damage", "", "", "_index"];
        private _before = if (_index < 0) then {damage _vehicle} else {_vehicle getHitIndex _index};
        _vehicle setVariable ["T_most", (_vehicle getVariable "T_most") max (_damage - _before)];
        nil
    }];
    _vehicle
};

// A soldier with a launcher. The rocket is put on the line from _from to _to, given in the vehicle, when it leaves the tube
T_shooter = {
    params ["_vehicle", "_from", "_to", "_launcher"];
    private _position = _vehicle modelToWorld _from;
    _position set [2, 0];
    private _soldier = (createGroup [east, true]) createUnit ["O_Soldier_F", _position, [], 0, "CAN_COLLIDE"];
    _soldier allowDamage false;
    _soldier disableAI "ALL";
    _soldier setPosATL _position;
    _soldier setDir (_soldier getDir _vehicle);
    removeAllWeapons _soldier;
    [_soldier, _launcher] call T_load;
    _soldier switchMove "AmovPercMstpSrasWlnrDnon";
    _soldier setVariable ["T_line", [_vehicle, _from, _to]];
    _soldier addEventHandler ["Fired", {
        params ["_soldier", "", "", "", "", "", "_rocket"];
        _soldier getVariable "T_line" params ["_vehicle", "_from", "_to"];
        private _start = _vehicle modelToWorldWorld _from;
        private _dir = vectorNormalized ((_vehicle modelToWorldWorld _to) vectorDiff _start);
        private _speed = vectorMagnitude velocity _rocket;
        _rocket setPosASL _start;
        _rocket setVectorDirAndUp [_dir, vectorNormalized (_dir vectorCrossProduct [_dir # 1, -(_dir # 0), 0.001])];
        _rocket setVelocity (_dir vectorMultiply _speed);
        _soldier setVariable ["T_shots", (_soldier getVariable ["T_shots", 0]) + 1];
    }];
    _soldier
};

T_load = {
    params ["_soldier", "_launcher"];
    if (secondaryWeapon _soldier == "") then {_soldier addWeapon _launcher};
    _soldier addWeaponItem [_launcher, getArray (configFile >> "CfgWeapons" >> _launcher >> "magazines") # 0, true];
    _soldier selectWeapon _launcher;
};

T_report = {
    params ["_passed", "_name", "_text"];
    _text = format ["%1 %2: %3", ["FAIL", "PASS"] select _passed, _name, _text];
    T_results pushBack _text;
    diag_log text ("DAMAGETEST " + _text);
    systemChat _text;
};

T_clean = {
    params ["_vehicle", ["_soldier", objNull]];
    {deleteVehicle _x} forEach (_vehicle getVariable "T_crew");
    deleteVehicle _soldier;
    deleteVehicle _vehicle;
};

T_percent = {
    params ["_state"];
    private _list = [];
    {
        if (_x > 0.015) then {_list pushBack format ["%1 %2", T_parts # _forEachIndex select [3], round (100 * _x)]};
    } forEach _state;
    _list joinString ", "
};

[] spawn {
    waitUntil {time > 1};
    player allowDamage false;
    player setPosATL [1950, 1950, 0];
    private _turretRight = [[35, 0, -0.4], [0, 0, -0.4]];
    private _turretFront = [[0.5, 35, -0.3], [0.5, 0, -0.4]];
    private _turretRear = [[0.3, -35, -0.3], [0.3, 0, -0.4]];
    private _sideRight = [[35, -0.8, -1.4], [0, -0.8, -1.4]];
    private _sideLeft = [[-35, -0.8, -1.4], [0, -0.8, -1.4]];
    private _rear = [[0.3, -35, -1.2], [0.3, 0, -1.2]];
    private _front = [[0.4, 35, -1.3], [0.4, 0, -1.3]];

    // Name, launcher, line, reactive armour whole, parts beside the hull that may break, shots that have to leave a mark, part to hurt
    // Two rockets break the plow. After that a rocket in the front marks the hull only with ACE vehicle damage
    private _marks = [2, 3] select (missionNamespace getVariable ["ace_vehicle_damage_enabled", false]);
    private _cases = [
        ["RPG-7, whole reactive armour", "launch_RPG7_F", _turretRight, true, ["HitTurret", "HitGun"], 2, "HitHull"],
        ["RPG-7, turret front", "launch_RPG7_F", _turretFront, false, ["HitTurret", "HitGun"], 3, "HitHull"],
        ["RPG-7, turret side", "launch_RPG7_F", _turretRight, false, ["HitTurret", "HitGun"], 3, "HitHull"],
        ["RPG-7, turret rear", "launch_RPG7_F", _turretRear, false, ["HitTurret", "HitGun"], 3, "HitHull"],
        ["RPG-7, right side", "launch_RPG7_F", _sideRight, false, ["HitRTrack", "HitGun"], 3, "HitRTrack"],
        ["RPG-7, left side", "launch_RPG7_F", _sideLeft, false, ["HitLTrack", "HitGun"], 3, "HitLTrack"],
        ["RPG-7, front", "launch_RPG7_F", _front, false, ["HitPlow"], _marks, "HitPlow"],
        ["RPG-32, turret side", "launch_RPG32_F", _turretRight, false, ["HitTurret", "HitGun"], 3, "HitHull"],
        ["RPG-32, right side", "launch_RPG32_F", _sideRight, false, ["HitRTrack", "HitGun", "HitFuel"], 3, "HitRTrack"]
    ];
    // A hit in the engine can set the vehicle on fire with ACE, which then burns other parts. So only the first shot counts there
    private _single = [
        ["RPG-7, rear", "launch_RPG7_F", _rear, false, ["HitEngine"], 1, "HitEngine"],
        ["RPG-32, rear", "launch_RPG32_F", _rear, false, ["HitEngine"], 1, "HitEngine"]
    ];

    {
        _x params ["_set", "_shots"];
        private _run = [];
        {
            _x params ["_name", "_launcher", "_line", "_armour"];
            private _vehicle = [_forEachIndex, _armour] call T_spawn;
            _run pushBack [_vehicle, ([_vehicle] + _line + [_launcher]) call T_shooter, _x, [[_vehicle] call T_state]];
        } forEach _set;
        sleep 2;
        for "_shot" from 1 to _shots do {
            {
                private _soldier = _x # 1;
                weaponState _soldier params ["", "_muzzle", "_mode"];
                _soldier forceWeaponFire [_muzzle, _mode];
            } forEach _run;
            sleep ([2.5, 1] select (_shots == 1));
            {
                _x params ["_vehicle", "_soldier", "_case", "_states"];
                _states pushBack ([_vehicle] call T_state);
                [_soldier, _case # 1] call T_load;
            } forEach _run;
        };
        {
            _x params ["_vehicle", "_soldier", "_case", "_states"];
            _case params ["_name", "", "", "_armour", "_near", "_marks", "_part"];
            private _last = _states select -1;
            private _seen = 0;
            for "_i" from 1 to _shots do {
                private _before = _states # (_i - 1);
                private _more = 0;
                {_more = _more max (_x - (_before # _forEachIndex))} forEach (_states # _i);
                if (_more > 0.015) then {_seen = _seen + 1};
            };
            private _far = T_parts select {!(_x in (_near + ["HitHull"])) && {_last # (T_parts find _x) > 0.15}};
            private _used = {"era" in toLower _x && {_vehicle getHitPointDamage _x >= 1}} count (getAllHitPointsDamage _vehicle # 0);
            private _most = _vehicle getVariable "T_most";
            private _dead = {!alive _x} count (_vehicle getVariable "T_crew");
            // ACE destroys the vehicle at 15
            private _passed = _far isEqualTo [] && {_seen >= _marks} && {_last # (T_parts find _part) > 0.04} && {_most < 12}
                && {alive _vehicle} && {_dead == 0} && {_soldier getVariable ["T_shots", 0] == _shots} && {!_armour || {_used == 1}};
            [_passed, _name, format ["%1 of %2 shots left a mark, highest %3, crew dead %4, damage in percent: %5",
                _seen, _shots, _most toFixed 1, _dead, [_last] call T_percent]] call T_report;
        } forEach _run;
        {[_x # 0, _x # 1] call T_clean} forEach _run;
        sleep 1;
    } forEach [[_cases, 3], [_single, 1]];

    // Mines, one each
    private _mines = [];
    {
        private _vehicle = [_forEachIndex, true] call T_spawn;
        _mines pushBack ([_vehicle] + _x);
    } forEach [
        // Name, place, parts beside the hull and the plow that may break, part to break
        ["mine at the right of the plow", [1.5, 4.2, 0], ["HitRTrack"], "HitRTrack"],
        ["mine at the left of the plow", [-1.5, 4.2, 0], ["HitLTrack"], "HitLTrack"],
        ["mine at the middle of the plow", [0, 4.2, 0], ["HitLTrack", "HitRTrack"], "HitPlow"],
        ["mine under the right track", [1.5, 1.2, 0], ["HitRTrack"], "HitRTrack"]
    ];
    sleep 1;
    {
        _x params ["_vehicle", "", "_place"];
        private _position = _vehicle modelToWorld _place;
        triggerAmmo createVehicle ["ATMine_Range_Ammo", [_position # 0, _position # 1, 0], [], 0, "CAN_COLLIDE"];
    } forEach _mines;
    sleep 1.5;
    {
        _x params ["_vehicle", "_name", "", "_near", "_part"];
        private _state = [_vehicle] call T_state;
        private _far = T_parts select {!(_x in (_near + ["HitHull", "HitPlow"])) && {_state # (T_parts find _x) > 0.15}};
        private _least = [0.9, 0.2] select (_part == "HitPlow");
        private _dead = {!alive _x} count (_vehicle getVariable "T_crew");
        private _passed = _far isEqualTo [] && {_state # (T_parts find _part) >= _least} && {_state # 0 < 0.6}
            && {alive _vehicle} && {_dead == 0};
        [_passed, _name, format ["crew dead %1, damage in percent: %2", _dead, [_state] call T_percent]] call T_report;
        [_vehicle] call T_clean;
    } forEach _mines;

    private _failed = {_x select [0, 4] == "FAIL"} count T_results;
    diag_log text format ["DAMAGETEST DONE, %1 failed of %2", _failed, count T_results];
    hint format ["Damage test: %1 failed of %2\n\n%3", _failed, count T_results, T_results joinString "\n"];
};
