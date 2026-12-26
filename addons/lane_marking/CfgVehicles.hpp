class CfgVehicles {
    class RoadCone_L_F;
    // Vanilla cone with a light, so it can be seen by day and night
    class GVAR(marker): RoadCone_L_F {
        author = AUTHOR;
        displayName = CSTRING(Marker);
        scope = 1;
        scopeCurator = 0;
        class ACE_Actions {
            class ACE_MainActions {
                displayName = CSTRING(Marker);
                distance = 3;
                condition = "true";
                statement = "";
                position = "[0, 0, 0.2]";
                class GVAR(pickUp) {
                    displayName = CSTRING(PickUp);
                    condition = "true";
                    statement = QUOTE([ARR_2(QQGVAR(pickUp),[_target])] call CBA_fnc_serverEvent);
                };
            };
        };
    };
};
