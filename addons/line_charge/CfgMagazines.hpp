class CfgMagazines {
    class VehicleMagazine;
    // The line charges are magazines of the commander's turret, so that vanilla and ACE rearming reload them. No weapon
    // uses them. One class for each launcher: setMagazineTurretAmmo cannot tell two magazines of one class apart
    class GVAR(chargeLeft): VehicleMagazine {
        author = AUTHOR;
        displayName = CSTRING(ChargeLeft);
        picture = "\A3\weapons_f\data\ui\gear_satchel_ca.paa";
        scope = 1;
        count = 1;
        ammo = QGVAR(ammo);
        initSpeed = 10;
    };
    class GVAR(chargeRight): GVAR(chargeLeft) {
        displayName = CSTRING(ChargeRight);
    };
};
