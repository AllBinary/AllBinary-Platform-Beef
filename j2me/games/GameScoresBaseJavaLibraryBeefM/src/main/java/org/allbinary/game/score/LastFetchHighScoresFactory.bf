// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class LastFetchHighScoresFactory
    {
        public HighScores[] highScoresArray;
        public static Object instance;

        static this()
        {
            LastFetchHighScoresFactory.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public this()
        {
            this.jfields_LastFetchHighScoresFactory();
        }

        public void jfields_LastFetchHighScoresFactory()
        {
            this.highScoresArray = NoHighScoresFactory.getInstance().NO_HIGH_SCORES;
        }
    

        public static LastFetchHighScoresFactory getInstance()
        {
        if (JR.same(LastFetchHighScoresFactory.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            LastFetchHighScoresFactory.instance = new LastFetchHighScoresFactory();
        }
        return ((LastFetchHighScoresFactory)(Object)(LastFetchHighScoresFactory.instance));
        }
    }
}

