#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        author = AUTHOR;
        authors[] = {"kolmipilot"};
        url = ECSTRING(Main,Url);
        name = COMPONENT_NAME;
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "kolmiabv_lane_marking",
            "kolmiabv_line_charge",
            "kolmiabv_plow",
            "A3_Anims_F_Config_Sdr",
            "A3_Armor_F",
            "A3_Sounds_F",
            "A3_Ui_F",
            "A3_Weapons_F"
        };
        units[] = {"kolmiabv_abv", "kolmiabv_abv_sand"};
        weapons[] = {};
        VERSION_CONFIG;
    };
};

#include "CfgArmorSimulations.hpp"
#include "CfgEventHandlers.hpp"
#include "CfgMoves.hpp"
#include "CfgVehicles.hpp"
#include "RscScreens.hpp"
