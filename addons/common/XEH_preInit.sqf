#include "script_component.hpp"

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

// With ACE all functions are in its interaction menu, without it in the action menu of the game
GVAR(hasACE) = isClass (configFile >> "CfgPatches" >> "ace_interact_menu");
