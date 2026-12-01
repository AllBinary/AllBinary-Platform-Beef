// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
namespace AllBinary
{

    public class GameSpeed
    {
        public static GameSpeed instance;

        static this()
        {
            GameSpeed.instance = new GameSpeed();
        }

        public this()
        {
        }
    

        public int32 getSpeed()
        {
        GameConfiguration speedGameConfiguration = GameConfigurationCentral.getInstance().SPEED;
        return ((speedGameConfiguration.getMaxValue().intValue() - speedGameConfiguration.getValue().intValue()) + 1);
        }
    

        public int32 getDelay()
        {
        GameConfiguration speedGameConfiguration = GameConfigurationCentral.getInstance().SPEED;
        return 19 * (speedGameConfiguration.getMaxValue().intValue() - speedGameConfiguration.getValue().intValue());
        }
    

        public static GameSpeed getInstance()
        {
        return GameSpeed.instance;
        }
    }
}

