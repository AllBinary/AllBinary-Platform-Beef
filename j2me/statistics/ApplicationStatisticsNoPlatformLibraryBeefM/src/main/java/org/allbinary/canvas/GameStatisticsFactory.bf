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

    public class GameStatisticsFactory : BaseGameStatistics
    {
        public static GameStatisticsFactory instance;

        static this()
        {
            GameStatisticsFactory.instance = new GameStatisticsFactory();
        }

        public this()
        {
        }
    

        public static GameStatisticsFactory getInstance()
        {
        return GameStatisticsFactory.instance;
        }
    

        public override void add(String string_)
        {
        }
    

        public override String toString()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

