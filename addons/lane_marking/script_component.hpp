#define COMPONENT lane_marking
#define COMPONENT_BEAUTIFIED Lane Marking
#include "\z\kolmiabv\addons\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#include "\z\kolmiabv\addons\main\script_macros.hpp"

#define CHECK_INTERVAL 0.25 // Seconds between checks of the distance travelled
#define SPACINGS [10, 20, 50, 100, 200] // Metres, choices in the interaction menu
#define RETURN_DISTANCE 15 // Metres to a vehicle that takes a picked up marker back
