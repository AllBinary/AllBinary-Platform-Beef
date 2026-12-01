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

    public class FinalPositionRaceTrackFactory
    {
        public const int32 FIRST_POSITION = 1;
        public static int32 index;

        static this()
        {
            FinalPositionRaceTrackFactory.index = FinalPositionRaceTrackFactory.FIRST_POSITION;
        }
    

        public this()
        {
        }
    

        public static int32 getInstance()
        {
        return FinalPositionRaceTrackFactory.index++;
        }
    

        public static void reset()
        {
        FinalPositionRaceTrackFactory.index = FinalPositionRaceTrackFactory.FIRST_POSITION;
        }
    }
}

