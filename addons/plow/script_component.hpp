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
#define HOLD_DISTANCE 6 // Metres ahead of the blade point. Mines in reach cannot go off by themselves
#define BLADE_DISTANCE 0.5 // Metres ahead of the blade point where a mine is removed or goes off
#define MIN_FORWARD_SPEED 0.3 // m/s. The plow only works while moving forward
#define REPAIR_TIME 30 // Seconds
#define BROKEN_DAMAGE 0.99 // Damage of the hit point from which on the plow does not clear mines
#define BROKEN_SPEED 0.5 // A broken plow moves at this share of the normal speed
#define STRONG_MINE 500 // Splash damage from which on a mine counts as an anti-tank mine
#define WEAK_MINE_SHARE 0.25 // Wear by a weaker mine, compared to an anti-tank mine
