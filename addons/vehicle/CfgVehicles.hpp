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

    // Stage 1 test vehicle: placeholder colours, no gun, no working breaching systems.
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
        reversed = 0; // The model is built facing +Z; the engine default turns it around

        // Crew: the model has no interior, so both seats use outside cameras
        hasDriver = 1;
        forceHideDriver = 1;
        driverAction = "Driver_MBT_03_cannon_F_out"; // Without a valid action nobody can enter the seat
        driverInAction = "Driver_MBT_01_cannon_F_in";
        driverForceOptics = 1;
        viewDriverInExternal = 0;
        memoryPointDriverOptics = "driverview";
        driverOpticsModel = "\A3\weapons_f\reticle\Optics_Driver_01_F";
        memoryPointsGetInDriver = "pos driver";
        memoryPointsGetInDriverDir = "pos driver dir";
        transportSoldier = 0;
        getInRadius = 4;

        // Protection
        armor = 600;
        armorStructural = 4;
        damageResistance = 0.02;
        crewVulnerable = 0;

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
        tracksSpeed = 2.04; // Measured in game: 1 moves the texture at 0.49 of the ground speed
        selectionLeftOffset = "PasOffsetL";
        selectionRightOffset = "PasOffsetP";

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
                armor = 1;
                radius = 0.4;
                passThrough = 1;
                explosionShielding = 0.2;
                minimalHit = 0.14;
            };
            class HitEngine: HitEngine {
                name = "hit_engine";
                visual = "-";
                armor = 0.8;
                radius = 0.35;
                passThrough = 0.2;
                explosionShielding = 0.2;
                minimalHit = 0.24;
            };
            class HitFuel: HitFuel {
                name = "hit_fuel";
                visual = "-";
            };
            class HitLTrack: HitLTrack {
                name = "hit_ltrack";
                visual = "-";
                armor = 0.6;
                radius = 0.4;
                passThrough = 0;
                explosionShielding = 1.4;
                minimalHit = 0.08;
            };
            class HitRTrack: HitRTrack {
                name = "hit_rtrack";
                visual = "-";
                armor = 0.6;
                radius = 0.4;
                passThrough = 0;
                explosionShielding = 1.4;
                minimalHit = 0.08;
            };
        };

        class Turrets {
            // Lookout seat only. The source model has no separate gun mount.
            class CommanderTurret: NewTurret {
                gunnerName = CSTRING(Commander);
                body = "commander_turret";
                gun = "commander_gun";
                animationSourceBody = "commander_turret";
                animationSourceGun = "commander_gun";
                animationSourceHatch = "";
                proxyType = "CPCommander";
                proxyIndex = 1;
                primaryGunner = 0;
                primaryObserver = 1;
                commanding = 2;
                weapons[] = {};
                magazines[] = {};
                minElev = -10;
                maxElev = 40;
                initElev = 0;
                minTurn = -360;
                maxTurn = 360;
                initTurn = 0;
                stabilizedInAxes = 3;
                memoryPointsGetInGunner = "pos commander";
                memoryPointsGetInGunnerDir = "pos commander dir";
                memoryPointGunnerOptics = "commanderview";
                gunnerOpticsModel = "\A3\weapons_f\reticle\Optics_Commander_02_F";
                gunnerForceOptics = 1;
                forceHideGunner = 1;
                viewGunnerInExternal = 0;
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

        // Mine plow, read by the plow addon
        EGVAR(plow,animation) = "plow_raise";
        EGVAR(plow,point) = "plow_blade"; // Memory point on the ground under the blade
        EGVAR(plow,size)[] = {2.3, 3.5}; // Half width and half length of the cleared area, metres. Mines go off about 3 m ahead of the blade

        // Line charges, read by the line_charge addon. Memory points, fired in this order
        EGVAR(line_charge,launchers)[] = {"launcher_l", "launcher_r"};

        class AnimationSources {
            class plow_raise {
                source = "user";
                animPeriod = 4;
                initPhase = 1; // Starts raised so it does not touch the ground
            };
        };
    };
};
