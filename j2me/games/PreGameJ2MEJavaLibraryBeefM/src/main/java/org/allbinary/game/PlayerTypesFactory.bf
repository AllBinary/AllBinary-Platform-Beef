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

    public class PlayerTypesFactory
    {
        public PlayerType PLAYER_TYPE_ONE;
        public PlayerType PLAYER_TYPE_TWO;
        public PlayerType PLAYER_TYPE_THREE;
        public static PlayerTypesFactory SINGLETON;

        static this()
        {
            PlayerTypesFactory.SINGLETON = new PlayerTypesFactory();
        }

        public this()
        {
            this.jfields_PlayerTypesFactory();
        }

        public void jfields_PlayerTypesFactory()
        {
            this.PLAYER_TYPE_ONE = new PlayerType("Player Type One", 0);
            this.PLAYER_TYPE_TWO = new PlayerType("Player Type Two", 1);
            this.PLAYER_TYPE_THREE = new PlayerType("Player Type Three", 2);
        }
    

        public static PlayerTypesFactory getInstance()
        {
        return PlayerTypesFactory.SINGLETON;
        }
    }
}

