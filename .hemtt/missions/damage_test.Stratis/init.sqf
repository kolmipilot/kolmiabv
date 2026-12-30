// Damage test. Run it before every release: hemtt launch damage_test, then Play. It takes about 1 minute
// It looks at the damage that each hit does to each part, before ACE vehicle damage rolls the dice, so the result is the
// same with that setting on and off. Every line of the result has to say PASS

T_results = [];
T_parts = ["HitHull", "HitEngine", "HitFuel", "HitLTrack", "HitRTrack", "HitTurret", "HitGun", "HitPlow"];

T_spawn = {
    params ["_type", "_wholeArmour"];
    private _vehicle = createVehicle [_type, [1770, 5560, 0], [], 0, "CAN_COLLIDE"];
    _vehicle setDir 0;
    _vehicle allowCrewInImmobile true;
    private _group = createGroup [west, true];
    private _crew = [0, 1] apply {_group createUnit ["B_crew_F", [1700, 5560, 0], [], 0, "NONE"]};
    {_x disableAI "ALL"} forEach _crew;
    (_crew # 0) moveInDriver _vehicle;
    (_crew # 1) moveInTurret [_vehicle, [0]];
    if (!_wholeArmour) then {
        {
            if ("era" in toLower _x) then {_vehicle setHitPointDamage [_x, 1]};
        } forEach (getAllHitPointsDamage _vehicle # 0);
    };
    T_hits = createHashMap;
    _vehicle addEventHandler ["HandleDamage", {
        params ["_vehicle", "", "_damage", "", "", "_index", "", "_hitPoint"];
        private _before = if (_index < 0) then {damage _vehicle} else {_vehicle getHitIndex _index};
        private _key = [toLower _hitPoint, "all"] select (_hitPoint == "");
        T_hits set [_key, (T_hits getOrDefault [_key, 0]) max (_damage - _before)];
        nil
    }];
    {
        _x addEventHandler ["HandleDamage", {
            T_hits set ["crew", (T_hits getOrDefault ["crew", 0]) max (_this # 2)];
            nil
        }];
    } forEach _crew;
    sleep 0.5;
    [_vehicle, _crew]
};

// Fires a shell or a rocket along a line, or sets off a mine if no speed is given. Positions are in the vehicle
T_hit = {
    params ["_vehicle", "_ammo", "_from", "_to", "_speed"];
    if (_speed == 0) exitWith {
        private _place = _vehicle modelToWorld _from;
        triggerAmmo createVehicle [_ammo, [_place # 0, _place # 1, 0], [], 0, "CAN_COLLIDE"];
    };
    private _start = _vehicle modelToWorldWorld _from;
    private _dir = vectorNormalized ((_vehicle modelToWorldWorld _to) vectorDiff _start);
    private _shot = createVehicle [_ammo, [0, 0, 500], [], 0, "CAN_COLLIDE"];
    _shot setPosASL _start;
    _shot setVectorDirAndUp [_dir, vectorNormalized (_dir vectorCrossProduct [_dir # 1, -(_dir # 0), 0.001])];
    _shot setVelocity (_dir vectorMultiply _speed);
};

T_case = {
    params ["_name", "_ammo", "_from", "_to", "_speed", "_wholeArmour", "_mayHit", ["_mustHit", []], ["_least", 0]];
    ["kolmiabv_abv", _wholeArmour] call T_spawn params ["_vehicle", "_crew"];
    [_vehicle, _ammo, _from, _to, _speed] call T_hit;
    sleep 1;

    private _far = T_parts select {!(_x in _mayHit) && {T_hits getOrDefault [toLower _x, 0] > 0.05}};
    private _missed = _mustHit select {T_hits getOrDefault [toLower _x, 0] < _least};
    private _used = (getAllHitPointsDamage _vehicle # 0) select {"era" in toLower _x && {_vehicle getHitPointDamage _x >= 1}};
    private _most = selectMax (values T_hits + [0]);
    private _all = T_hits getOrDefault ["all", 0];
    private _hurt = T_hits getOrDefault ["crew", 0];
    // ACE destroys the vehicle at 15. An untouched vehicle means the shot missed
    private _passed = _far isEqualTo [] && {_missed isEqualTo []} && {_most < 12} && {_all < 0.2} && {_hurt < 0.5}
        && {_most > 0} && {alive _vehicle} && {!_wholeArmour || {count _used == 1}};
    private _text = format ["%1 %2: vehicle %3, crew %4, highest %5, %6", ["FAIL", "PASS"] select _passed, _name,
        _all toFixed 2, _hurt toFixed 2, _most toFixed 1,
        (T_parts select {T_hits getOrDefault [toLower _x, 0] > 0.05}) apply {format ["%1 %2", _x select [3], (T_hits get toLower _x) toFixed 2]}];
    T_results pushBack _text;
    diag_log text ("DAMAGETEST " + _text);
    systemChat _text;

    {deleteVehicle _x} forEach _crew;
    deleteVehicle _vehicle;
    sleep 0.3;
};

[] spawn {
    waitUntil {time > 1};
    player allowDamage false;
    player setPosATL [1730, 5560, 0];
    private _turret = [[30, 0, -0.4], [0, 0, -0.4]];
    private _side = [[30, -0.8, -1.4], [0, -0.8, -1.4]];
    private _rear = [[0.3, -30, -1.2], [0.3, 0, -1.2]];
    private _front = [[0.4, 30, -1.3], [0.4, 0, -1.3]];
    {
        _x params ["_name", "_ammo", "_line", "_speed", "_wholeArmour", "_parts"];
        ([_name, _ammo] + _line + [_speed, _wholeArmour] + _parts) call T_case;
    } forEach [
        // Name, ammunition, from and to, speed, reactive armour whole, [parts it may damage, parts it has to damage, least damage]
        ["PG-7, whole reactive armour", "R_PG7_F", _turret, 250, true, [["HitTurret", "HitGun"]]],
        ["PG-32, whole reactive armour", "R_PG32V_F", _turret, 250, true, [["HitTurret", "HitGun"]]],
        ["Titan, whole reactive armour", "M_Titan_AT", _turret, 180, true, [["HitTurret", "HitGun"]]],
        ["PG-7, turret", "R_PG7_F", _turret, 250, false, [["HitTurret", "HitGun"], ["HitTurret"], 0.15]],
        ["PG-32, turret", "R_PG32V_F", _turret, 250, false, [["HitTurret", "HitGun"], ["HitTurret"], 0.3]],
        ["PG-32, right side", "R_PG32V_F", _side, 250, false, [["HitRTrack", "HitGun", "HitFuel"], ["HitRTrack"], 0.3]],
        ["PG-32, rear", "R_PG32V_F", _rear, 250, false, [["HitEngine"], ["HitEngine"], 0.3]],
        ["PG-32, front", "R_PG32V_F", _front, 250, false, [["HitPlow"]]],
        ["mine at the right of the plow", "ATMine_Range_Ammo", [[1.5, 4.2, 0], []], 0, false, [["HitRTrack", "HitPlow"], ["HitRTrack"], 0.9]],
        ["mine at the left of the plow", "ATMine_Range_Ammo", [[-1.5, 4.2, 0], []], 0, false, [["HitLTrack", "HitPlow"], ["HitLTrack"], 0.9]],
        ["mine at the middle of the plow", "ATMine_Range_Ammo", [[0, 4.2, 0], []], 0, false, [["HitLTrack", "HitRTrack", "HitPlow"], ["HitPlow"], 0.3]],
        ["mine under the right track", "ATMine_Range_Ammo", [[1.5, 1.2, 0], []], 0, false, [["HitRTrack"], ["HitRTrack"], 0.9]]
    ];
    private _failed = {_x select [0, 4] == "FAIL"} count T_results;
    diag_log text format ["DAMAGETEST DONE, %1 failed of %2", _failed, count T_results];
    hint format ["Damage test: %1 failed of %2\n\n%3", _failed, count T_results, T_results joinString "\n"];
};
