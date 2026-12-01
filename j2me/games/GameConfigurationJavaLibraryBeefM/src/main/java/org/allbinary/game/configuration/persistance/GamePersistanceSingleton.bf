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

    public class GamePersistanceSingleton : KeyValuePersistance
    {
        public static GamePersistanceSingleton GAME_PERSISTANCE;

        static this()
        {
            GamePersistanceSingleton.GAME_PERSISTANCE = new GamePersistanceSingleton();
        }
    

        public static GamePersistanceSingleton getInstance()
        {
        return GamePersistanceSingleton.GAME_PERSISTANCE;
        }
    

        public this() : base(GamePersistanceStrings.getInstance().SAVED_GAME_RECORD_ID)
        {
        
        }
    }
}

