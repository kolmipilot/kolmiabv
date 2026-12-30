class CfgAmmo {
    class APERSMine_Range_Ammo;
    class ATMine_Range_Ammo;
    // These replace a mine that goes off on the blade. The script damages the plow. The blast is too weak for the hull
    // and the tracks behind it, but not for people nearby
    class GVAR(blast): ATMine_Range_Ammo {
        hit = 10;
        indirectHit = 10;
        indirectHitRange = 3;
    };
    class GVAR(blastSmall): APERSMine_Range_Ammo {};
};
