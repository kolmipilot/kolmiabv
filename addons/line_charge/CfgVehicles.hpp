class CBA_Extended_EventHandlers_base;

class CfgVehicles {
    class Static;
    // Near end of a laid charge. The rest of the line is drawn with simple objects
    class GVAR(charge): Static {
        author = AUTHOR;
        displayName = CSTRING(Charge);
        scope = 1;
        model = QPATHTOF(data\charge_segment.p3d);
        destrType = "DestructNo";
        // ACE only compiles the interaction menu of classes that run CBA init event handlers
        class EventHandlers {
            class CBA_Extended_EventHandlers: CBA_Extended_EventHandlers_base {};
        };
        class ACE_Actions {
            class ACE_MainActions {
                displayName = CSTRING(Charge);
                distance = 4;
                condition = "true";
                statement = "";
                position = "[0, 0, 0.1]";
                class GVAR(lightFuze) {
                    displayName = CSTRING(LightFuze);
                    condition = QUOTE(!(_target getVariable [ARR_2(QQGVAR(fuzeLit),false)]));
                    statement = QUOTE([ARR_2(_target,_player)] call FUNC(lightFuze));
                };
            };
        };
    };
};
