class CfgAmmo {
    class ATMine_Range_Ammo;
    // Replaces a mine that goes off on the blade, so the blast damages the plow and barely the hull
    class GVAR(blast): ATMine_Range_Ammo {
        hit = 50;
        indirectHit = 50;
        indirectHitRange = 3;
    };
};
