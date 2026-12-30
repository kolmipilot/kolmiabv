#define COMPONENT vehicle
#define COMPONENT_BEAUTIFIED Vehicle
#include "\z\kolmiabv\addons\main\script_mod.hpp"

// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE
// #define ENABLE_PERFORMANCE_COUNTERS

#include "\z\kolmiabv\addons\main\script_macros.hpp"

// Reactive armour. The model has the selections era_<name>, era_<name>_point and era_<name>_pos
// ACE vehicle damage destroys the whole vehicle at a damage of 15 or more to any hit point. With an armor of 100 a PG-7 did 15.6
#define ERA_HITPOINT(NAME) \
    class HitERA_##NAME { \
        name = QUOTE(era_##NAME##_point); \
        armorComponent = QUOTE(era_##NAME); \
        simulation = QEGVAR(vehicle,era); \
        armor = -250; \
        minimalHit = 1; \
        passThrough = 0; \
        radius = 0.16; \
        explosionShielding = 0.01; \
        visual = "-"; \
        class DestructionEffects { \
            ammoExplosionEffect = ""; \
            effectRadius = 1; \
            ignoreFuel = 1; \
            class Explo { \
                simulation = "particles"; \
                type = "MineExplosionParticles"; \
                position = QUOTE(era_##NAME##_pos); \
                intensity = 0.01; \
                interval = 1; \
                lifeTime = 0.01; \
            }; \
            class Smoke: Explo { \
                type = "ERASmoke"; \
                lifeTime = 0.05; \
            }; \
            class Sound: Explo { \
                simulation = "sound"; \
                type = "ERA_Explosion"; \
                lifeTime = 1; \
            }; \
        }; \
    }

#define ERA_SOURCE(NAME) \
    class HitERA_##NAME##_src { \
        source = "Hit"; \
        hitpoint = QUOTE(HitERA_##NAME); \
        raw = 1; \
    }

#define SCREEN_INTERVAL 0.2 // Seconds between two updates of the screens
#define CAPS_INTERVAL 2 // Seconds between two looks at the smoke launchers while tubes are empty
#define CAPS_DISTANCE 300 // Metres from the camera within which the caps of the smoke launchers are seen flying
#define CAPS_LIFETIME 8 // Seconds until the caps on the ground disappear
#define CAP_RADIUS 0.032 // Metres
#define HATCH_TIMEOUT 3 // Seconds to wait for the driver to get out of or into the hatch
#define TURRET_LOSS 0.8 // Damage to the whole vehicle from hits in the turret: about ten RPG-7 with ACE vehicle damage
#define CUPOLA_TURN 85 // Degrees the cupola with the M2 can turn each way before the barrel meets the superstructure

#define IDC_SPEED 101
#define IDC_RPM 102
#define IDC_HEADING 103
#define IDC_FUEL 104
#define IDC_FUEL_BAR 105
#define IDC_ENGINE 106
#define IDC_TRACK_L 107
#define IDC_TRACK_R 108
#define IDC_PLOW 109
#define IDC_MARKING 110
#define IDC_LAUNCHER_L 111
#define IDC_LAUNCHER_R 112
#define IDC_CHARGE 113
#define IDC_AMMO 114
#define IDC_SMOKE 115
#define IDC_ERA 116
#define IDC_TURRET 117

#define BAR_WIDTH 0.9 // Of the full fuel bar, share of the screen width

#define COLOR_OK 0.55, 0.95, 0.65, 1
#define COLOR_WARN 1, 0.75, 0.25, 1
#define COLOR_BAD 1, 0.35, 0.3, 1
#define COLOR_LABEL 0.8, 0.85, 0.85, 1
