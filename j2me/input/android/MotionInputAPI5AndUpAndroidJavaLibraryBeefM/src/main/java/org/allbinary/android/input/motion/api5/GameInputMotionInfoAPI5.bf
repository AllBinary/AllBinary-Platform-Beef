// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2009 AllBinary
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

    public class GameInputMotionInfoAPI5 : GameInputMotionInfo
    {
        public static GameInputMotionInfoAPI5 instance;

        static this()
        {
            GameInputMotionInfoAPI5.instance = new GameInputMotionInfoAPI5();
        }
    

        public static GameInputMotionInfoAPI5 getInstance()
        {
        return GameInputMotionInfoAPI5.instance;
        }
    

        public this() : base(JInteger.MAX_VALUE, 10)
        {
        
        }
    }
}

