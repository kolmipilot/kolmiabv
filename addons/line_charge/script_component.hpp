#define COMPONENT line_charge
#define COMPONENT_BEAUTIFIED Line Charge
#include "\z\kolmiabv\addons\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#include "\z\kolmiabv\addons\main\script_macros.hpp"

#define MAX_FIRE_SPEED 2 // km/h
#define FLIGHT_TIME 3 // Seconds until the charge has landed
#define START_DISTANCE 40 // Metres from the vehicle to the near end
#define SEGMENT_COUNT 20
#define SEGMENT_LENGTH 5 // Metres
#define LANE_HALF_WIDTH 4 // Metres
#define DETONATION_DELAY 3 // Seconds after landing before it can be set off
#define DETONATION_STEP 0.03 // Seconds between two explosions along the line
#define BLAST_REACH 30 // Metres, beyond the reach of the explosions, whose damage adds up along the line
#define PROTECT_LEAD 0.5 // Seconds for clients to protect the mines they own before the first explosion
#define PROTECT_TAIL 1 // Seconds the mines stay protected after the last explosion
#define FUZE_TIME 30 // Seconds, when set off by hand
#define RELOAD_TIME 120 // Seconds per launcher
#define RELOAD_DISTANCE 15 // Metres to an ammunition vehicle
