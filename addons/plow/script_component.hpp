#define COMPONENT plow
#define COMPONENT_BEAUTIFIED Plow
#include "\z\kolmiabv\addons\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#include "\z\kolmiabv\addons\main\script_macros.hpp"

#define PLOW_RAISED 1
#define PLOW_LOWERED 0
#define CHECK_INTERVAL 0.1 // Seconds between checks for mines
#define MIN_FORWARD_SPEED 0.3 // m/s. The plow only works while moving forward
#define REPAIR_TIME 30 // Seconds
