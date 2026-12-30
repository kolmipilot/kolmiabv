class CfgAmmo {
    class ShellBase;
    // Never fired. ACE reads the size of a charge from it when rearming
    class GVAR(ammo): ShellBase {
        hit = 1;
        indirectHit = 0;
        indirectHitRange = 0;
        ace_rearm_caliber = 230;
        model = "\A3\Weapons_F\Ammo\shell"; // ACE throws it out when the ammunition of a wreck burns
    };

    class DemoCharge_Remote_Ammo;
    // One of the explosions along the line
    class GVAR(blast): DemoCharge_Remote_Ammo {
        hit = 300;
        indirectHit = 300;
        indirectHitRange = 6;
    };
};
