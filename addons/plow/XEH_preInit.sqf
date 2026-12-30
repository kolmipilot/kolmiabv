#include "script_component.hpp"

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

GVAR(taken) = []; // Mines and charges that a plow has dealt with. Only used on the server

call FUNC(initSettings);
