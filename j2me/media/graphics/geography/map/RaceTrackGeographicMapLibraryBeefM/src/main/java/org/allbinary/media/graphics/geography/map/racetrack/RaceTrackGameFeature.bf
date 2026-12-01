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

    public class RaceTrackGameFeature : GameFeature
    {
        public static GameFeature MINI_MAP;
        public static GameFeature AUTO_FINISH_AI;

        static this()
        {
            RaceTrackGameFeature.MINI_MAP = new RaceTrackGameFeature("Mini Map");
            RaceTrackGameFeature.AUTO_FINISH_AI = new RaceTrackGameFeature("Auto Finish AI");
        }
    

        public this(String name) : base(name)
        {
        
        }
    }
}

