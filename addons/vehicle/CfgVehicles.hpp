class CfgVehicles {
    class LandVehicle;
    class Tank: LandVehicle {
        class NewTurret;
        class HitPoints;
    };
    class Tank_F: Tank {
        class HitPoints: HitPoints {
            class HitHull;
            class HitEngine;
            class HitFuel;
            class HitLTrack;
            class HitRTrack;
        };
    };

    // Stands in for the vehicle for a moment while smoke is fired, see fnc_fireSmoke
    class Static;
    class GVAR(smokeSource): Static {
        author = AUTHOR;
        scope = 1;
        scopeCurator = 0;
        model = "\A3\Structures_F_Enoch\Decals\Horizontal\Decal_damage_long_04_F.p3d"; // The grenades start as far from the middle as it is high, 6.6 m. It has nothing to collide with
        smokeLauncherGrenadeCount = 8; // Half of the 16 tubes
        smokeLauncherVelocity = 14;
        smokeLauncherOnTurret = 0; // Uses the direction of the object
        smokeLauncherAngle = 120;
    };

    class kolmiabv_abv: Tank_F {
        author = AUTHOR;
        displayName = CSTRING(ABV);
        scope = 2;
        scopeCurator = 2;
        side = 1;
        faction = "BLU_F";
        crew = "B_crew_F";
        typicalCargo[] = {"B_crew_F"};
        vehicleClass = "Armored";
        editorSubcategory = "EdSubcat_Tanks";
        model = QPATHTOF(data\kolmiabv_abv.p3d);
        ace_repair_spareTracks = 4;
        ace_cargo_space = 10; // The usual 4 of a tank and room for three more tracks of size 2
        editorPreview = QPATHTOF(data\preview_abv.jpg);
        // Screens, drawn from RscScreens.hpp
        hiddenSelections[] = {
            "screen_dash", "screen_status",
            "camo_hull_1", "camo_hull_2", "camo_hull_3", "camo_hull_4", "camo_super_1", "camo_super_2", "camo_super_3", "camo_super_4", "camo_gear", "camo_parts"
        };
        hiddenSelectionsTextures[] = {
            "#(rgb,1024,1024,1)ui('kolmiabv_vehicle_driverScreen','kolmiabv_vehicle_driverScreen','ca')",
            "#(rgb,1024,1024,1)ui('kolmiabv_vehicle_commanderScreen','kolmiabv_vehicle_commanderScreen','ca')",
            QPATHTOF(data\abv_hull_1_co.paa), QPATHTOF(data\abv_hull_2_co.paa),
            QPATHTOF(data\abv_hull_3_co.paa), QPATHTOF(data\abv_hull_4_co.paa),
            QPATHTOF(data\abv_super_1_co.paa), QPATHTOF(data\abv_super_2_co.paa),
            QPATHTOF(data\abv_super_3_co.paa), QPATHTOF(data\abv_super_4_co.paa),
            QPATHTOF(data\abv_gear_co.paa), QPATHTOF(data\abv_parts_co.paa)
        };
        class TextureSources {
            class Woodland {
                displayName = CSTRING(Woodland);
                author = AUTHOR;
                textures[] = {
                    "#(rgb,1024,1024,1)ui('kolmiabv_vehicle_driverScreen','kolmiabv_vehicle_driverScreen','ca')",
                    "#(rgb,1024,1024,1)ui('kolmiabv_vehicle_commanderScreen','kolmiabv_vehicle_commanderScreen','ca')",
                    QPATHTOF(data\abv_hull_1_co.paa), QPATHTOF(data\abv_hull_2_co.paa),
                    QPATHTOF(data\abv_hull_3_co.paa), QPATHTOF(data\abv_hull_4_co.paa),
                    QPATHTOF(data\abv_super_1_co.paa), QPATHTOF(data\abv_super_2_co.paa),
                    QPATHTOF(data\abv_super_3_co.paa), QPATHTOF(data\abv_super_4_co.paa),
                    QPATHTOF(data\abv_gear_co.paa), QPATHTOF(data\abv_parts_co.paa)
                };
                materials[] = {
                    "", "", // The screens keep theirs
                    QPATHTOF(data\abv_hull_1.rvmat), QPATHTOF(data\abv_hull_2.rvmat),
                    QPATHTOF(data\abv_hull_3.rvmat), QPATHTOF(data\abv_hull_4.rvmat),
                    QPATHTOF(data\abv_super_1.rvmat), QPATHTOF(data\abv_super_2.rvmat),
                    QPATHTOF(data\abv_super_3.rvmat), QPATHTOF(data\abv_super_4.rvmat),
                    QPATHTOF(data\abv_gear.rvmat), QPATHTOF(data\abv_parts.rvmat)
                };
                factions[] = {};
            };
            class Sand: Woodland {
                displayName = CSTRING(Sand);
                textures[] = {
                    "#(rgb,1024,1024,1)ui('kolmiabv_vehicle_driverScreen','kolmiabv_vehicle_driverScreen','ca')",
                    "#(rgb,1024,1024,1)ui('kolmiabv_vehicle_commanderScreen','kolmiabv_vehicle_commanderScreen','ca')",
                    QPATHTOF(data\abv_hull_1_sand_co.paa), QPATHTOF(data\abv_hull_2_sand_co.paa),
                    QPATHTOF(data\abv_hull_3_sand_co.paa), QPATHTOF(data\abv_hull_4_sand_co.paa),
                    QPATHTOF(data\abv_super_1_sand_co.paa), QPATHTOF(data\abv_super_2_sand_co.paa),
                    QPATHTOF(data\abv_super_3_sand_co.paa), QPATHTOF(data\abv_super_4_sand_co.paa),
                    QPATHTOF(data\abv_gear_sand_co.paa), QPATHTOF(data\abv_parts_sand_co.paa)
                };
                materials[] = {
                    "", "", // The screens keep theirs
                    QPATHTOF(data\abv_hull_1_sand.rvmat), QPATHTOF(data\abv_hull_2_sand.rvmat),
                    QPATHTOF(data\abv_hull_3_sand.rvmat), QPATHTOF(data\abv_hull_4_sand.rvmat),
                    QPATHTOF(data\abv_super_1_sand.rvmat), QPATHTOF(data\abv_super_2_sand.rvmat),
                    QPATHTOF(data\abv_super_3_sand.rvmat), QPATHTOF(data\abv_super_4_sand.rvmat),
                    QPATHTOF(data\abv_gear_sand.rvmat), QPATHTOF(data\abv_parts_sand.rvmat)
                };
            };
        };
        textureList[] = {"Woodland", 1};
        GVAR(hasScreens) = 1;
        GVAR(lockTurret) = 1; // The turret stays forward while the driver's head is out of the hatch, which is right under its front
        reversed = 0; // The model is built facing +Z; the engine default turns it around

        // Crew. Turned in, both seats look at the interior in the crew view LODs; turned out, at the outer LODs
        hasDriver = 1;
        hideProxyInCombat = 1;
        forceHideDriver = 0;
        canHideDriver = -1;
        driverAction = QGVAR(driverOut); // Keeps the hands inside the hatch ring
        driverInAction = QGVAR(driverIn);
        driverLeftHandAnimName = "";
        driverRightHandAnimName = "";
        driverForceOptics = 0;
        viewDriverInExternal = 0;
        LODDriverTurnedIn = 1100;
        LODDriverTurnedOut = 0;
        LODDriverOpticsIn = 0;
        animationSourceHatch = "hatchDriver";
        driverCompartments = "Compartment1";
        getInAction = "GetInLow";
        getOutAction = "GetOutLow";
        memoryPointDriverOptics = "driverview";
        driverOpticsModel = "\A3\weapons_f\reticle\Optics_Driver_01_F";
        memoryPointsGetInDriver = "pos driver";
        memoryPointsGetInDriverDir = "pos driver dir";
        transportSoldier = 0;
        getInRadius = 4;
        // ACE get-in points at the hatches instead of at the seats. Must repeat the model path exactly
        ace_quickmount_seatPositions[] = {QPATHTOF(data\kolmiabv_abv.p3d), {
            {{}, "_target selectionPosition ['hatch_driver', 'Memory']"},
            {{-1}, "_target selectionPosition ['hatch_driver', 'Memory']"},
            {{0}, "_target selectionPosition ['hatch_commander', 'Memory']"}
        }};

        // Protection
        // The hit points lie just under the plates in the model. A rocket goes off at the plate and reaches none that lie deeper
        armor = 900;
        armorStructural = 3;
        damageResistance = 0.00547;
        crewVulnerable = 0;
        crewExplosionProtection = 0.9999; // As in the tanks of the game. Tank_F has 0.9995, with which a mine kills the crew and leaves the tracks alone

        // With ACE vehicle damage switched on, ACE decides what each hit does. It leaves hit points alone that are not listed here
        ace_vehicle_damage_eraHitpoints[] = {
            "HitERA_front_1", "HitERA_front_2", "HitERA_front_3",
            "HitERA_cheek_l_1", "HitERA_cheek_l_2", "HitERA_cheek_l_3",
            "HitERA_cheek_r_1", "HitERA_cheek_r_2", "HitERA_cheek_r_3",
            "HitERA_side_l_1", "HitERA_side_l_2", "HitERA_side_r_1",
            "HitERA_side_r_2"
        };

        // Damage to the plow and the engine adds up as on a wheel, and nothing else of the vehicle breaks with it. Damage to the
        // hull adds up as on a track, by a tenth for each minimalHit. As a hull, ACE would mostly ignore an RPG-7 and now and then
        // break the engine and both tracks at once
        ace_vehicle_damage_hitpointAlias[] = {{"wheel", {"HitPlow", "HitEngine"}}, {"track", {"HitHull"}}};
        GVAR(gradualHitpoints)[] = {"HitTurret", "HitGun"}; // Added up in the same way. ACE takes no alias for these two
        ace_vehicle_damage_turretDetonationProb = 0; // There are no shells in the turret. ACE has the same for the CRV-6e
        ace_vehicle_damage_turretFireProb = 0;

        // Driving
        simulation = "tankX";
        maxSpeed = 65;
        enginePower = 1119; // 1500 hp gas turbine
        peakTorque = 5300;
        idleRpm = 900;
        redRpm = 3000;
        maxOmega = 314.16; // redRpm in rad/s
        minOmega = 94.25; // idleRpm in rad/s
        torqueCurve[] = {{0, 0.6}, {0.3, 0.9}, {0.5, 1}, {0.7, 0.9}, {0.9, 0.7}, {1, 0.4}};
        engineMOI = 6;
        clutchStrength = 180;
        thrustDelay = 0.2;
        brakeIdleSpeed = 1.78;
        dampingRateFullThrottle = 0.3;
        dampingRateZeroThrottleClutchEngaged = 5;
        dampingRateZeroThrottleClutchDisengaged = 0.5;
        tankTurnForce = 718300; // 11 * mass
        latency = 0.1;
        engineLosses = 25;
        transmissionLosses = 15;
        fuelCapacity = 82.5; // Same as the Slammer in game; not litres
        ace_refuel_fuelCapacity = 1900; // Litres
        waterLeakiness = 10;
        maxFordingDepth = 1.2;
        class complexGearbox {
            GearboxRatios[] = {"R2", -2.0, "R1", -4.4, "N", 0, "D1", 4.4, "D2", 2.6, "D3", 1.5, "D4", 0.7};
            TransmissionRatios[] = {"High", 10};
            gearBoxMode = "auto";
            moveOffGear = 1;
            driveString = "D";
            neutralString = "N";
            reverseString = "R";
            gearUpMaxCoef = 0.95;
            gearDownMaxCoef = 0.85;
            gearUpMinCoef = 0.65;
            gearDownMinCoef = 0.55;
            transmissionDelay = 0.1;
        };
        numberPhysicalWheels = 14; // Tank_F assumes 16
        wheelCircumference = 2.38; // 2 * pi * 0.379 m
        class Wheels {
            class Left1 {
                boneName = "damper_l1"; // Damper bone, not the visual wheel bone
                center = "wheel_1_1_axis";
                boundary = "wheel_1_1_bound";
                side = "left";
                steering = 0;
                suspForceAppPointOffset = "wheel_1_1_axis";
                tireForceAppPointOffset = "wheel_1_1_axis";
                suspTravelDirection[] = {0, -1, 0};
                width = 0.65;
                mass = 150;
                MOI = 50;
                dampingRate = 0.1;
                dampingRateInAir = 8000;
                maxBrakeTorque = 20000;
                maxHandBrakeTorque = 40000;
                maxCompression = 0.15; // Keep equal to offset1 in model.cfg
                maxDroop = 0.15; // Keep equal to -offset0 in model.cfg
                sprungMass = 4664; // 65300 kg / 14 wheels
                springStrength = 305000; // sprungMass * 9.81 / maxDroop
                springDamperRate = 52000; // About 0.7 of critical damping
                longitudinalStiffnessPerUnitGravity = 100000;
                latStiffX = 25;
                latStiffY = 280;
                frictionVsSlipGraph[] = {{0, 1}, {0.5, 1}, {1, 1}};
            };
            class Left2: Left1 {
                boneName = "damper_l2";
                center = "wheel_1_2_axis";
                boundary = "wheel_1_2_bound";
                suspForceAppPointOffset = "wheel_1_2_axis";
                tireForceAppPointOffset = "wheel_1_2_axis";
            };
            class Left3: Left1 {
                boneName = "damper_l3";
                center = "wheel_1_3_axis";
                boundary = "wheel_1_3_bound";
                suspForceAppPointOffset = "wheel_1_3_axis";
                tireForceAppPointOffset = "wheel_1_3_axis";
            };
            class Left4: Left1 {
                boneName = "damper_l4";
                center = "wheel_1_4_axis";
                boundary = "wheel_1_4_bound";
                suspForceAppPointOffset = "wheel_1_4_axis";
                tireForceAppPointOffset = "wheel_1_4_axis";
            };
            class Left5: Left1 {
                boneName = "damper_l5";
                center = "wheel_1_5_axis";
                boundary = "wheel_1_5_bound";
                suspForceAppPointOffset = "wheel_1_5_axis";
                tireForceAppPointOffset = "wheel_1_5_axis";
            };
            class Left6: Left1 {
                boneName = "damper_l6";
                center = "wheel_1_6_axis";
                boundary = "wheel_1_6_bound";
                suspForceAppPointOffset = "wheel_1_6_axis";
                tireForceAppPointOffset = "wheel_1_6_axis";
            };
            class Left7: Left1 {
                boneName = "damper_l7";
                center = "wheel_1_7_axis";
                boundary = "wheel_1_7_bound";
                suspForceAppPointOffset = "wheel_1_7_axis";
                tireForceAppPointOffset = "wheel_1_7_axis";
            };
            class Right1: Left1 {
                boneName = "damper_r1";
                center = "wheel_2_1_axis";
                boundary = "wheel_2_1_bound";
                suspForceAppPointOffset = "wheel_2_1_axis";
                tireForceAppPointOffset = "wheel_2_1_axis";
                side = "right";
            };
            class Right2: Left1 {
                boneName = "damper_r2";
                center = "wheel_2_2_axis";
                boundary = "wheel_2_2_bound";
                suspForceAppPointOffset = "wheel_2_2_axis";
                tireForceAppPointOffset = "wheel_2_2_axis";
                side = "right";
            };
            class Right3: Left1 {
                boneName = "damper_r3";
                center = "wheel_2_3_axis";
                boundary = "wheel_2_3_bound";
                suspForceAppPointOffset = "wheel_2_3_axis";
                tireForceAppPointOffset = "wheel_2_3_axis";
                side = "right";
            };
            class Right4: Left1 {
                boneName = "damper_r4";
                center = "wheel_2_4_axis";
                boundary = "wheel_2_4_bound";
                suspForceAppPointOffset = "wheel_2_4_axis";
                tireForceAppPointOffset = "wheel_2_4_axis";
                side = "right";
            };
            class Right5: Left1 {
                boneName = "damper_r5";
                center = "wheel_2_5_axis";
                boundary = "wheel_2_5_bound";
                suspForceAppPointOffset = "wheel_2_5_axis";
                tireForceAppPointOffset = "wheel_2_5_axis";
                side = "right";
            };
            class Right6: Left1 {
                boneName = "damper_r6";
                center = "wheel_2_6_axis";
                boundary = "wheel_2_6_bound";
                suspForceAppPointOffset = "wheel_2_6_axis";
                tireForceAppPointOffset = "wheel_2_6_axis";
                side = "right";
            };
            class Right7: Left1 {
                boneName = "damper_r7";
                center = "wheel_2_7_axis";
                boundary = "wheel_2_7_bound";
                suspForceAppPointOffset = "wheel_2_7_axis";
                tireForceAppPointOffset = "wheel_2_7_axis";
                side = "right";
            };
        };

        // Effects
        // The track textures move with the vehicle. One texture repeat is 6 shoes, 1.164 m
        selectionLeftOffset = "PasOffsetL";
        selectionRightOffset = "PasOffsetP";
        tracksSpeed = 2.04; // Measured in game: 1 moves the texture at 0.49 of the ground speed

        memoryPointTrack1L = "track_ll";
        memoryPointTrack1R = "track_lr";
        memoryPointTrack2L = "track_rl";
        memoryPointTrack2R = "track_rr";
        memoryPointSupply = "supply";
        class Exhausts {
            class Exhaust1 {
                position = "exhaust";
                direction = "exhaust_dir";
                effect = "ExhaustEffectTankBack";
            };
        };

        // Vanilla Slammer sounds, from A3_Sounds_F
        soundGetIn[] = {"A3\Sounds_F_EPB\Tracked\noises\get_in_out.wss", 0.56234133, 1};
        soundGetOut[] = {"A3\Sounds_F_EPB\Tracked\noises\get_in_out.wss", 0.56234133, 1, 20};
        soundEngineOnInt[] = {"A3\Sounds_F\vehicles2\armor\MBT_01\MBT_01_Engine_Int_Start.wss", 0.56234133, 1};
        soundEngineOffInt[] = {"A3\Sounds_F\vehicles2\armor\MBT_01\MBT_01_Engine_Int_Stop.wss", 0.56234133, 1};
        soundEngineOnExt[] = {"A3\Sounds_F\vehicles2\armor\MBT_01\MBT_01_Engine_Ext_Start.wss", 6.3095737, 1, 100};
        soundEngineOffExt[] = {"A3\Sounds_F\vehicles2\armor\MBT_01\MBT_01_Engine_Ext_Stop.wss", 6.3095737, 1, 100};
        class Sounds {
            soundSetsInt[] = {
                "MBT_01_Engine_RPM0_INT_SoundSet",
                "MBT_01_Engine_RPM1_INT_SoundSet",
                "MBT_01_Engine_RPM2_INT_SoundSet",
                "MBT_01_Engine_RPM3_INT_SoundSet",
                "MBT_01_Engine_RPM4_INT_SoundSet",
                "MBT_01_Engine_RPM5_INT_SoundSet",
                "MBT_01_Engine_RPM6_INT_SoundSet",
                "MBT_01_Engine_INT_Burst_SoundSet",
                "MBT_01_Tracks_01_INT_SoundSet",
                "MBT_01_Tracks_02_INT_SoundSet",
                "MBT_01_Tracks_03_INT_SoundSet",
                "MBT_01_Tracks_04_INT_SoundSet",
                "MBT_01_Tracks_05_INT_SoundSet",
                "MBT_01_Tracks_06_INT_SoundSet",
                "MBT_01_Interior_Tone_Engine_Off_SoundSet",
                "MBT_01_Interior_Tone_Engine_On_SoundSet",
                "MBT_01_Rattling_INT_SoundSet",
                "MBT_01_Rain_INT_SoundSet",
                "MBT_01_Tracks_Brake_Hard_INT_SoundSet",
                "MBT_01_Tracks_Brake_Soft_INT_SoundSet",
                "MBT_01_Tracks_Turn_Hard_INT_SoundSet",
                "MBT_01_Tracks_Turn_Soft_INT_SoundSet",
                "MBT_01_Drive_Water_INT_SoundSet",
                "MBT_01_Drive_Dirt_INT_SoundSet",
                "Tracks_Movement_Dirt_Int_01_SoundSet",
                "Tracks_Surface_Soft_Int_SoundSet",
                "Tracks_Surface_Sand_Int_SoundSet",
                "Tracks_Surface_Squeaks_Soft_Int_SoundSet",
                "Tracks_Surface_Squeaks_Hard_Int_SoundSet",
                "Tanks_Material_Strain_Int_SoundSet",
                "Tank_General_Collision_Int_SoundSet"
            };
            soundSetsExt[] = {
                "MBT_01_Engine_RPM0_EXT_SoundSet",
                "MBT_01_Engine_RPM1_EXT_SoundSet",
                "MBT_01_Engine_RPM2_EXT_SoundSet",
                "MBT_01_Engine_RPM3_EXT_SoundSet",
                "MBT_01_Engine_RPM4_EXT_SoundSet",
                "MBT_01_Engine_RPM5_EXT_SoundSet",
                "MBT_01_Engine_RPM6_EXT_SoundSet",
                "MBT_01_Engine_EXT_Burst_SoundSet",
                "MBT_01_Tracks_01_EXT_SoundSet",
                "MBT_01_Tracks_02_EXT_SoundSet",
                "MBT_01_Tracks_03_EXT_SoundSet",
                "MBT_01_Tracks_04_EXT_SoundSet",
                "MBT_01_Tracks_05_EXT_SoundSet",
                "MBT_01_Tracks_06_EXT_SoundSet",
                "MBT_01_Rain_EXT_SoundSet",
                "MBT_01_Tracks_Brake_Hard_EXT_SoundSet",
                "MBT_01_Tracks_Brake_Soft_EXT_SoundSet",
                "MBT_01_Tracks_Turn_Hard_EXT_SoundSet",
                "MBT_01_Tracks_Turn_Soft_EXT_SoundSet",
                "MBT_01_Drive_Water_EXT_SoundSet",
                "MBT_01_Drive_Dirt_EXT_SoundSet",
                "Tracks_Movement_Dirt_Ext_01_SoundSet",
                "Tracks_Surface_Soft_Ext_SoundSet",
                "Tracks_Surface_Sand_Ext_SoundSet",
                "Tracks_Surface_Squeaks_Soft_Ext_SoundSet",
                "Tracks_Surface_Squeaks_Hard_Ext_SoundSet",
                "Tank_General_Collision_SoundShader"
            };
        };

        class HitPoints: HitPoints {
            class HitHull: HitHull {
                name = "hit_hull";
                visual = "-";
                armor = 2.4;
                radius = 0.3;
                passThrough = 1;
                explosionShielding = 0.2;
                minimalHit = 0.08;
            };
            class HitEngine: HitEngine {
                name = "hit_engine";
                visual = "-";
                armor = 1.15;
                radius = 0.35;
                passThrough = 0.2;
                explosionShielding = 0.2;
                minimalHit = 0.25;
            };
            class HitFuel: HitFuel {
                name = "hit_fuel";
                visual = "-";
                minimalHit = 0.3;
                armor = 0.6;
            };
            class HitLTrack: HitLTrack {
                name = "hit_ltrack";
                visual = "-";
                armor = -650;
                radius = 0.3;
                passThrough = 0;
                explosionShielding = 0.8;
                minimalHit = 0.0738462;
            };
            class HitRTrack: HitRTrack {
                name = "hit_rtrack";
                visual = "-";
                armor = -650;
                radius = 0.3;
                passThrough = 0;
                explosionShielding = 0.8;
                minimalHit = 0.0738462;
            };
            // The plow. Mines at the lowered blade wear it down through the plow addon, everything else through the game.
            // It is not part of the structure, so a broken plow does not destroy the vehicle
            class HitPlow {
                name = "hit_plow";
                visual = "-";
                armor = 1;
                radius = 0.4;
                passThrough = 0;
                explosionShielding = 0.3;
                minimalHit = 0.14;
            };
            // Reactive armour in groups of three or four tiles. Each is a body of its own in the Fire Geometry LOD.
            // A shot goes through it and loses speed depending on the warhead, see CfgArmorSimulations. The names have to
            // start with HitERA, or ACE offers to repair every group by itself
            ERA_HITPOINT(front_1);
            ERA_HITPOINT(front_2);
            ERA_HITPOINT(front_3);
            ERA_HITPOINT(cheek_l_1);
            ERA_HITPOINT(cheek_l_2);
            ERA_HITPOINT(cheek_l_3);
            ERA_HITPOINT(cheek_r_1);
            ERA_HITPOINT(cheek_r_2);
            ERA_HITPOINT(cheek_r_3);
            ERA_HITPOINT(side_l_1);
            ERA_HITPOINT(side_l_2);
            ERA_HITPOINT(side_r_1);
            ERA_HITPOINT(side_r_2);
        };

        class Turrets {
            // The superstructure turns 90 degrees each way with the launchers. The cupola with the M2 goes on from there,
            // to the point where the barrel would hit the superstructure
            class CommanderTurret: NewTurret {
                gunnerName = CSTRING(Commander);
                body = "commander_turret";
                gun = "commander_gun";
                animationSourceBody = "commander_turret";
                animationSourceGun = "commander_gun";
                animationSourceHatch = "hatchCommander";
                proxyType = "CPCommander";
                proxyIndex = 1;
                primaryGunner = 0;
                primaryObserver = 1;
                commanding = 2;
                weapons[] = {"HMG_M2_Mounted", "SmokeLauncher"};
                magazines[] = {
                    "100Rnd_127x99_mag_Tracer_Red", "100Rnd_127x99_mag_Tracer_Red", "100Rnd_127x99_mag_Tracer_Red", "100Rnd_127x99_mag_Tracer_Red",
                    "100Rnd_127x99_mag_Tracer_Red", "100Rnd_127x99_mag_Tracer_Red", "100Rnd_127x99_mag_Tracer_Red", "100Rnd_127x99_mag_Tracer_Red",
                    "SmokeLauncherMag", "SmokeLauncherMag",
                    QEGVAR(line_charge,chargeLeft), QEGVAR(line_charge,chargeRight)
                };
                memoryPointGun = "usti hlavne";
                gunBeg = "usti hlavne"; // Muzzle
                gunEnd = "konec hlavne"; // Receiver
                selectionFireAnim = "zasleh"; // Muzzle flash proxy, hidden unless firing
                soundServo[] = {"A3\Sounds_F\vehicles\armor\noises\servo_armor_comm.wss", 0.56234133, 1, 30};
                soundServoVertical[] = {"A3\Sounds_F\vehicles\armor\noises\servo_armor_comm.wss", 0.56234133, 1, 30};
                minElev = -8;
                maxElev = 45;
                initElev = 0;
                maxHorizontalRotSpeed = 0.8; // The whole superstructure turns
                maxVerticalRotSpeed = 1.2;
                minTurn = -175;
                maxTurn = 175;
                initTurn = 0;
                stabilizedInAxes = 3;
                memoryPointsGetInGunner = "pos commander";
                memoryPointsGetInGunnerDir = "pos commander dir";
                memoryPointGunnerOptics = "commanderview";
                gunnerOpticsModel = "\A3\weapons_f\reticle\Optics_Commander_02_F";
                memoryPointGunnerOutOptics = "gunnerview"; // Over the sights of the M2
                gunnerOutOpticsModel = "\A3\weapons_f\reticle\optics_empty"; // Must not be empty, or there is no sight view
                gunnerOutForceOptics = 0;
                gunnerForceOptics = 0;
                forceHideGunner = 0;
                canHideGunner = -1;
                viewGunnerInExternal = 0;
                inGunnerMayFire = 1;
                outGunnerMayFire = 1;
                gunnerAction = "gunner_offroad01"; // Stands with the hands at the grips of the M2
                gunnerLeftHandAnimName = "commander_gun"; // Hands follow the elevation of the gun
                gunnerRightHandAnimName = "commander_gun";
                gunnerInAction = "Commander_MBT_01_cannon_F_in";
                gunnerGetInAction = "GetInLow";
                gunnerGetOutAction = "GetOutLow";
                gunnerCompartments = "Compartment1";
                LODTurnedIn = 1000;
                LODTurnedOut = 0;
                LODOpticsIn = 0;
                turretInfoType = "RscOptics_MBT_01_commander";
                // Complete, without a base class: naming NewTurret's own one here would replace NewTurret for all tanks
                class HitPoints {
                    // Heavy like the hull, and the vehicle does not blow up from it
                    class HitTurret {
                        name = "hit_turret";
                        material = -1;
                        visual = "-";
                        armor = 1.7;
                        radius = 0.4;
                        passThrough = 1;
                        explosionShielding = 0.2;
                        minimalHit = 0.14;
                        isTurret = 1;
                    };
                    class HitGun {
                        name = "hit_gun";
                        material = -1;
                        visual = "-";
                        armor = 0.2;
                        radius = 0.2;
                        passThrough = 0;
                        explosionShielding = 0.4;
                        minimalHit = 0.1;
                        isGun = 1;
                    };
                };
                class ViewGunner { // Turned in: the periscopes and the screens below them in one view
                    initAngleX = -14;
                    minAngleX = -65;
                    maxAngleX = 85;
                    initAngleY = 0;
                    minAngleY = -150;
                    maxAngleY = 150;
                    initFov = 0.95; // Wide enough for the whole status screen in 16:9
                    minFov = 0.25;
                    maxFov = 1.25;
                };
                class ViewOptics {
                    initAngleX = 0;
                    minAngleX = -30;
                    maxAngleX = 30;
                    initAngleY = 0;
                    minAngleY = -100;
                    maxAngleY = 100;
                    initFov = 0.7;
                    minFov = 0.1;
                    maxFov = 0.7;
                    visionMode[] = {"Normal", "NVG"};
                };
            };
        };

        // Screens inside: the driver's shows the view ahead, the commander's the view of the observation device
        class RenderTargets {
            class driver_display {
                renderTarget = "kolmiabv_driver_pip"; // Same name as in the model texture
                BBoxes[] = {"pip_drv_tl", "pip_drv_tr", "pip_drv_bl", "pip_drv_br"};
                class CameraView1 {
                    pointPosition = "driverview";
                    pointDirection = "driverview_dir";
                    renderVisionMode = 0;
                    renderQuality = 2;
                    fov = 0.8;
                    turret[] = {-1};
                };
            };
            class commander_display {
                renderTarget = "kolmiabv_commander_pip";
                BBoxes[] = {"pip_com_tl", "pip_com_tr", "pip_com_bl", "pip_com_br"};
                class CameraView1 {
                    pointPosition = "commanderview";
                    pointDirection = "commanderview_dir";
                    renderVisionMode = 0;
                    renderQuality = 2;
                    fov = 0.3;
                    turret[] = {0};
                };
            };
        };

        // Lights. The lenses glow through these selections of the model
        selectionBackLights = "zadni svetlo";
        selectionBrakeLights = "brzdove svetlo";
        class Reflectors {
            class Left {
                color[] = {1900, 1800, 1700};
                ambient[] = {5, 5, 5};
                position = "light_l";
                direction = "light_l_dir";
                hitpoint = "light_l";
                selection = "light_l";
                size = 1;
                innerAngle = 90;
                outerAngle = 165;
                coneFadeCoef = 10;
                intensity = 1;
                useFlare = 1;
                dayLight = 0;
                flareSize = 1;
                class Attenuation {
                    start = 1;
                    constant = 0;
                    linear = 0;
                    quadratic = 0.25;
                    hardLimitStart = 60;
                    hardLimitEnd = 90;
                };
            };
            class Right: Left {
                position = "light_r";
                direction = "light_r_dir";
                hitpoint = "light_r";
                selection = "light_r";
            };
        };
        aggregateReflectors[] = {{"Left", "Right"}};

        // Smoke grenade dischargers on the turret. The game would launch the grenades to the front of the hull, so it gets
        // none here and fnc_fireSmoke launches them with the values of the class smokeSource above
        smokeLauncherGrenadeCount = 0;
        GVAR(smokeSource) = QGVAR(smokeSource);
        GVAR(smokeDirection)[] = {"launcher_l", "launcher_l_dir"}; // Memory points on the turret, from the back to the front
        GVAR(smokeCaps)[] = {"smoke_salvo_1", "smoke_salvo_2"}; // Animation sources in the order of the salvos: 1 hides the caps
        GVAR(smokeTubes)[] = { // Tubes of each salvo. The memory points <name>_a and <name>_b are the mouth and a point in front of it
            {"smoke_tube_l1", "smoke_tube_l3", "smoke_tube_l5", "smoke_tube_l7", "smoke_tube_r1", "smoke_tube_r3", "smoke_tube_r5", "smoke_tube_r7"},
            {"smoke_tube_l2", "smoke_tube_l4", "smoke_tube_l6", "smoke_tube_l8", "smoke_tube_r2", "smoke_tube_r4", "smoke_tube_r6", "smoke_tube_r8"}
        };
        GVAR(smokeCapModel) = QPATHTOF(data\abv_smoke_cap.p3d); // Flies away when a tube fires

        // Mine plow, read by the plow addon
        EGVAR(plow,animation) = "plow_raise";
        EGVAR(plow,hitPoint) = "HitPlow"; // Its damage is the condition of the plow
        EGVAR(plow,point) = "plow_blade"; // Memory point on the ground under the blade
        EGVAR(plow,size)[] = {2.3, 3.5, 10.5}; // Half width of the plow, reach of the blade from the point and distance from the point to just behind the vehicle, metres

        // Line charges, read by the line_charge addon. Memory points, fired in this order
        EGVAR(line_charge,launchers)[] = {"launcher_l", "launcher_r"};
        EGVAR(line_charge,magazines)[] = {QEGVAR(line_charge,chargeLeft), QEGVAR(line_charge,chargeRight)};
        EGVAR(line_charge,hatches)[] = {"launcher_l_open", "launcher_r_open"}; // Animation sources: lid and rail, 0 closed
        EGVAR(line_charge,rockets)[] = {"launcher_l_fired", "launcher_r_fired"}; // Animation sources: 1 hides the rocket and its charge

        // Lane markers, read by the lane_marking addon. Memory points where the markers land
        EGVAR(lane_marking,points)[] = {"marker_l", "marker_r"};
        EGVAR(lane_marking,animation) = "lane_marking"; // Animation source of the dispensers: 1 is unfolded

        class AnimationSources {
            class plow_raise {
                source = "user";
                animPeriod = 4;
                initPhase = 1; // Starts raised so it does not touch the ground
            };
            class launcher_l_open {
                source = "user";
                animPeriod = 5;
                initPhase = 0;
            };
            class launcher_r_open: launcher_l_open {};
            class launcher_l_fired {
                source = "user";
                animPeriod = 0.001;
                initPhase = 0;
            };
            class launcher_r_fired: launcher_l_fired {};
            class smoke_salvo_1: launcher_l_fired {};
            class smoke_salvo_2: launcher_l_fired {};
            class lane_marking {
                source = "user";
                animPeriod = 4;
                initPhase = 0;
            };
            // 1 holds the turret at the front and leaves the whole turn to the cupola, see data\model.cfg
            class turret_lock {
                source = "user";
                animPeriod = 0.001;
                initPhase = 0;
            };
            // Offset of the turret while it moves to or from the front. 0.5 is none, and a whole unit is half a turn
            class turret_swing {
                source = "user";
                animPeriod = 2;
                initPhase = 0.5;
            };
            class HitLTrack_src { // Takes a destroyed track off its wheels in data\model.cfg
                source = "Hit";
                hitpoint = "HitLTrack";
                raw = 1;
            };
            class HitRTrack_src: HitLTrack_src {
                hitpoint = "HitRTrack";
            };
            class HitPlow_src { // Hides and shows the conditions of the plow in data\model.cfg
                source = "Hit";
                hitpoint = "HitPlow";
                raw = 1;
            };
            ERA_SOURCE(front_1);
            ERA_SOURCE(front_2);
            ERA_SOURCE(front_3);
            ERA_SOURCE(cheek_l_1);
            ERA_SOURCE(cheek_l_2);
            ERA_SOURCE(cheek_l_3);
            ERA_SOURCE(cheek_r_1);
            ERA_SOURCE(cheek_r_2);
            ERA_SOURCE(cheek_r_3);
            ERA_SOURCE(side_l_1);
            ERA_SOURCE(side_l_2);
            ERA_SOURCE(side_r_1);
            ERA_SOURCE(side_r_2);
        };
    };

    class kolmiabv_abv_sand: kolmiabv_abv {
        author = AUTHOR;
        displayName = CSTRING(ABV_Sand);
        editorPreview = QPATHTOF(data\preview_abv_sand.jpg);
        hiddenSelectionsTextures[] = {
            "#(rgb,1024,1024,1)ui('kolmiabv_vehicle_driverScreen','kolmiabv_vehicle_driverScreen','ca')",
            "#(rgb,1024,1024,1)ui('kolmiabv_vehicle_commanderScreen','kolmiabv_vehicle_commanderScreen','ca')",
            QPATHTOF(data\abv_hull_1_sand_co.paa), QPATHTOF(data\abv_hull_2_sand_co.paa),
            QPATHTOF(data\abv_hull_3_sand_co.paa), QPATHTOF(data\abv_hull_4_sand_co.paa),
            QPATHTOF(data\abv_super_1_sand_co.paa), QPATHTOF(data\abv_super_2_sand_co.paa),
            QPATHTOF(data\abv_super_3_sand_co.paa), QPATHTOF(data\abv_super_4_sand_co.paa),
            QPATHTOF(data\abv_gear_sand_co.paa), QPATHTOF(data\abv_parts_sand_co.paa)
        };
        hiddenSelectionsMaterials[] = {
            "", "", // The screens keep theirs. The sand paint has darker materials, or it glares in the sun
            QPATHTOF(data\abv_hull_1_sand.rvmat), QPATHTOF(data\abv_hull_2_sand.rvmat),
            QPATHTOF(data\abv_hull_3_sand.rvmat), QPATHTOF(data\abv_hull_4_sand.rvmat),
            QPATHTOF(data\abv_super_1_sand.rvmat), QPATHTOF(data\abv_super_2_sand.rvmat),
            QPATHTOF(data\abv_super_3_sand.rvmat), QPATHTOF(data\abv_super_4_sand.rvmat),
            QPATHTOF(data\abv_gear_sand.rvmat), QPATHTOF(data\abv_parts_sand.rvmat)
        };
        textureList[] = {"Sand", 1};
    };
};
