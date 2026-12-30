#define COMPONENT line_charge
#define COMPONENT_BEAUTIFIED Line Charge
#include "\z\kolmiabv\addons\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#include "\z\kolmiabv\addons\main\script_macros.hpp"

#define MAX_FIRE_SPEED 2 // km/h
#define PULL_TIME 3 // Seconds the rocket flies
#define FLIGHT_TIME 4.5 // Seconds until the charge has landed
#define FLIGHT_HEIGHT 20 // Metres, highest point of the rocket above the straight line
#define HATCH_CLOSE_DELAY 2 // Seconds after landing until the launcher closes
#define START_DISTANCE 40 // Metres from the vehicle to the near end
#define SEGMENT_COUNT 20
#define SEGMENT_LENGTH 5 // Metres
#define FLIGHT_RANGE (START_DISTANCE + SEGMENT_COUNT * SEGMENT_LENGTH) // Metres from the vehicle to the far end
#define LANE_HALF_WIDTH 4 // Metres
#define DETONATION_DELAY 3 // Seconds after landing before it can be set off
#define DETONATION_STEP 0.03 // Seconds between two explosions along the line
#define BLAST_REACH 30 // Metres, beyond the reach of the explosions, whose damage adds up along the line
#define PROTECT_LEAD 0.5 // Seconds for clients to protect the mines they own before the first explosion
#define PROTECT_TAIL 1 // Seconds the mines stay protected after the last explosion
#define FUZE_TIME 30 // Seconds, when set off by hand
#define HIDE_DELAY 0.5 // Seconds until terrain objects that did not fall over are hidden
#define LIGHTING_TIME 5 // Seconds to light the fuze by hand
#define DANGEROUS_PRIORITY -10 // Below every other entry of the action menu
