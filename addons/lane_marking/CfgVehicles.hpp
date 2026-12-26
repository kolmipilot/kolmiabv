class CBA_Extended_EventHandlers_base;

class CfgVehicles {
    class Static;
    // Flag with a light at the tip, so it can be seen by day and night. Vehicles drive through it
    class GVAR(marker): Static {
        author = AUTHOR;
        displayName = CSTRING(Marker);
        scope = 1;
        scopeCurator = 0;
        model = QPATHTOF(data\flag.p3d);
        destrType = "DestructNo";
        // ACE only compiles the interaction menu of classes that run CBA init event handlers
        class EventHandlers {
            class CBA_Extended_EventHandlers: CBA_Extended_EventHandlers_base {};
        };
        class ACE_Actions {
            class ACE_MainActions {
                displayName = CSTRING(Marker);
                distance = 3;
                condition = "true";
                statement = "";
                position = "[0, 0, 0.6]";
                class GVAR(pickUp) {
                    displayName = CSTRING(PickUp);
                    condition = "true";
                    statement = QUOTE([ARR_2(QQGVAR(pickUp),[_target])] call CBA_fnc_serverEvent);
                };
            };
        };
    };
};
