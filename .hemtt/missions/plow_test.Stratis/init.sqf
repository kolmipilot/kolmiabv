// Driving test of the mine plow. Run it before every release: hemtt launch plow_test, then Play. It takes about 3 minutes
// Real mines, a crew that can be hurt, and a mine that always goes off. Every line of the result has to say PASS
// A case fails if a mine goes off with its full force within 9 m, the crew or a track is damaged, or the wear of the
// plow is not that of one hit for each mine

T_results = [];
T_events = [];

// Hits that a mine counts for
T_weight = {
    params ["_mine"];
    [0.25, 1] select (getNumber (configOf _mine >> "indirectHit") >= 500)
};

T_report = {
    params ["_passed", "_text"];
    _text = (["FAIL ", "PASS "] select _passed) + _text;
    T_results pushBack _text;
    diag_log text ("PLOWTEST " + _text);
    systemChat _text;
};

// The game sometimes leaves a deleted mine in place, and then the plow meets it again. Here it does so for certain,
// because an object only disappears in the next frame. Each mine may only count and go off once, and has one chance
T_once = {
    params ["_name", "_mine", "_count", "_chance", "_lowest", "_highest"];
    kolmiabv_plow_detonationChance = _chance;
    private _hits = 0;
    private _blasts = 0;
    for "_i" from 0 to _count - 1 do {
        isNil {
            private _place = T_start getPos [15 + 4 * (_i mod 10), 36 * floor (_i / 10)];
            private _object = createMine [_mine, [_place # 0, _place # 1, 0], [], 0];
            private _weight = [_object] call T_weight;
            for "_pass" from 1 to 6 do {_hits = _hits + ([_object] call kolmiabv_plow_fnc_removeMine) / _weight};
            private _new = nearestMines [_place, ["kolmiabv_plow_blast", "kolmiabv_plow_blastSmall"], 1];
            _blasts = _blasts + count _new;
            {deleteVehicle _x} forEach _new;
        };
        sleep 0.02;
    };
    private _passed = _hits == _blasts && {_hits >= _lowest} && {_hits <= _highest};
    [_passed, format ["%1: %2 mines, 6 passes each, %3 hits, %4 blasts", _name, _count, _hits, _blasts]] call T_report;
};

// The drives steer along a path that is worked out beforehand, with a constant speed
T_drive = {
    params ["_name", "_speed", "_radius", "_count", "_spacing", "_width", "_lowerWhileMoving", ["_mine", "ATMine"], ["_maxHits", 1000]];
    kolmiabv_plow_detonationChance = 1;
    kolmiabv_plow_maxHits = _maxHits;
    kolmiabv_plow_maxSpeed = _speed;
    T_events = [];

    private _vehicle = createVehicle ["kolmiabv_abv", T_start, [], 0, "CAN_COLLIDE"];
    _vehicle setDir T_dir;
    _vehicle setPosATL T_start;
    T_vehicle = _vehicle;
    private _group = createGroup [west, true];
    private _crew = [0, 1] apply {_group createUnit ["B_crew_F", [T_start # 0 - 60, T_start # 1, 0], [], 0, "NONE"]};
    {_x disableAI "ALL"} forEach _crew;
    (_crew # 0) moveInDriver _vehicle;
    (_crew # 1) moveInTurret [_vehicle, [0]];
    {
        _x addEventHandler ["HandleDamage", {
            params ["", "", "_damage"];
            if (_damage > 0.05) then {T_events pushBack ["crew", _damage]};
            nil
        }];
    } forEach _crew;
    sleep 1.5;
    if (!_lowerWhileMoving) then {
        [_vehicle, _crew # 0] call kolmiabv_plow_fnc_toggle;
        sleep 5;
    };

    // Path with a point every metre. A radius of 0 is straight, "S" in the name changes the side every 15 m
    private _position = getPosATL _vehicle;
    private _dir = getDir _vehicle;
    private _mines = [];
    private _weights = [];
    T_path = [];
    private _length = 22 + _count * _spacing + 16;
    for "_i" from 1 to _length do {
        _position = _position getPos [1, _dir];
        T_path pushBack [_position # 0, _position # 1, 0];
        if (_i >= 22 + _spacing * count _mines && {count _mines < _count}) then {
            private _side = -_width + 2 * _width * ((count _mines * 0.381966) mod 1);
            private _place = _position getPos [_side, _dir + 90];
            private _object = createMine [_mine, [_place # 0, _place # 1, 0], [], 0];
            _object addEventHandler ["Explode", {
                params ["_projectile", "_place"];
                T_events pushBack ["blast", typeOf _projectile, T_vehicle distance ASLToAGL _place];
            }];
            _mines pushBack _object;
            _weights pushBack ([_object] call T_weight);
        };
        if (_radius != 0 && _i > 8) then {
            private _turn = [1, -1] select ("S" in _name && {floor ((_i - 8) / 15) mod 2 == 1});
            _dir = _dir + _turn * deg (1 / _radius);
        };
    };

    _vehicle engineOn true;
    T_speed = _speed / 3.6;
    private _handle = addMissionEventHandler ["EachFrame", {
        private _here = getPosATL T_vehicle;
        private _near = 0;
        private _best = 1e9;
        {
            private _distance = _here distance2D _x;
            if (_distance < _best) then {_best = _distance; _near = _forEachIndex};
        } forEach T_path;
        private _to = T_path select ((_near + 7) min (count T_path - 1));
        private _error = ((_here getDir _to) - getDir T_vehicle + 540) mod 360 - 180;
        private _angular = angularVelocityModelSpace T_vehicle;
        T_vehicle setVelocityModelSpace [0, T_speed, velocityModelSpace T_vehicle # 2];
        T_vehicle setAngularVelocityModelSpace [_angular # 0, _angular # 1, (rad _error * 2 * T_speed / 7) max -0.8 min 0.8];
    }];
    if (_lowerWhileMoving) then {
        sleep 0.4;
        [_vehicle, _crew # 0] call kolmiabv_plow_fnc_toggle;
    };
    private _end = T_path # (count T_path - 1);
    private _limit = time + _length / T_speed + 5;
    private _plow = 0;
    // A broken plow protects nothing. That case ends with the blast that breaks it
    waitUntil {
        sleep 0.05;
        _plow = _vehicle getHitPointDamage "HitPlow";
        _vehicle distance2D _end < 9 || {time > _limit} || {_plow > 0.98}
    };
    T_speed = 0;
    sleep 0.7;
    removeMissionEventHandler ["EachFrame", _handle];

    private _blasts = T_events select {_x # 0 == "blast"};
    private _full = {!("kolmiabv" in (_x # 1)) && {_x # 2 < 9}} count _blasts;
    private _hurt = {_x # 0 == "crew"} count T_events;
    private _tracks = (_vehicle getHitPointDamage "HitLTrack") max (_vehicle getHitPointDamage "HitRTrack");
    private _cleared = {isNull _x} count _mines;
    // One hit for each mine that is gone, no more and no less
    private _hits = 0;
    {
        if (isNull _x) then {_hits = _hits + _weights # _forEachIndex};
    } forEach _mines;
    private _isOnce = abs (_plow - (_hits / _maxHits min 1)) < 0.1 / _maxHits;
    // Mines that nothing cleared would make an empty test look good
    private _passed = _full == 0 && {_hurt == 0} && {_tracks < 0.05} && {alive _vehicle} && {_isOnce} && {_cleared >= _count / 2 || _plow > 0.98};
    [_passed, format ["%1: %2 km/h, %3 of %4 mines cleared, full blasts %5, crew hits %6, tracks %7, plow %8, hits %9 of %10",
        _name, _speed, _cleared, _count, _full, _hurt, _tracks toFixed 2, _plow toFixed 2, _plow * _maxHits, _hits]] call T_report;

    {deleteVehicle _x} forEach (_mines + _crew);
    deleteVehicle _vehicle;
    sleep 0.5;
};

[] spawn {
    waitUntil {time > 1};
    player allowDamage false;
    private _airfield = [[1770, 5560, 0], 20];
    private _track = [[3556.78, 5599.19, 0], 80]; // Uneven dirt road
    T_start = _airfield # 0;
    ["each mine counts once", "ATMine", 60, 1, 60, 60] call T_once;
    ["each antipersonnel mine counts once", "APERSMine", 60, 1, 60, 60] call T_once;
    ["one chance for each mine, 10 %", "ATMine", 400, 0.1, 16, 64] call T_once;
    {
        _x params ["_place", "_arguments"];
        _place params ["_start", "_dir"];
        T_start = _start;
        T_dir = _dir;
        player setPosATL (_start getPos [40, _dir - 90]);
        _arguments call T_drive;
    } forEach [
        // Name, km/h, radius of the turn, mines, metres between them, half width of the field, lowered while moving
        [_airfield, ["straight", 12, 0, 8, 3, 1.9, false]],
        [_airfield, ["straight, fast", 40, 0, 10, 4, 1.9, false]],
        [_airfield, ["lowered at 30", 30, 0, 6, 8, 1.9, true]],
        [_airfield, ["lowered at 50", 50, 0, 6, 12, 1.9, true]],
        [_airfield, ["right turn", 12, 20, 20, 1.6, 4.2, false]],
        [_airfield, ["left turn", 12, -25, 20, 1.6, 4.2, false]],
        [_airfield, ["fast turn", 25, 35, 20, 2, 4.2, false]],
        [_airfield, ["S bends", 15, 20, 24, 1.6, 4.2, false]],
        [_airfield, ["antipersonnel", 20, 0, 8, 3, 1.9, false, "APERSMine"]],
        [_airfield, ["SLAM", 20, 0, 8, 3, 1.9, false, "SLAMDirectionalMine"]],
        [_airfield, ["breaks at the 5th", 12, 0, 8, 6, 1.9, false, "ATMine", 5]],
        [_track, ["uneven road", 25, 0, 10, 6, 1.9, false]],
        [_track, ["uneven road, lowered at 40", 40, 0, 8, 9, 1.9, true]]
    ];
    private _failed = {_x select [0, 4] == "FAIL"} count T_results;
    diag_log text format ["PLOWTEST DONE, %1 failed of %2", _failed, count T_results];
    hint format ["Plow test: %1 failed of %2\n\n%3", _failed, count T_results, T_results joinString "\n"];
};
