class CfgArmorSimulations {
    class Armor_ERA_Light;
    // hit[] is the damage to the tiles, speed[] the speed left behind them. First value: tiles whole, second: used up.
    // Unlike in the vanilla class, a high explosive shell nearby does not strip the whole vehicle
    class GVAR(era): Armor_ERA_Light {
        class AP { // Also explosively formed penetrators
            hit[] = {1};
            speed[] = {0.9, 1};
        };
        class HE {
            hit[] = {0.1, 1};
            speed[] = {1};
        };
        class HEAT { // A strong jet loses little speed in the tiles, so without the 4 a Titan does not use a group up
            hit[] = {4, 1};
            speed[] = {0.05, 1};
        };
        class TandemHEAT {
            hit[] = {4, 1};
            speed[] = {0.85, 1};
        };
    };
};
