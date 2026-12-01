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

    public class MusicStrings
    {
        public String SONG_EXTRA;
        public String LEFT_VOLUME;
        public String RIGHT_VOLUME;
        public static MusicStrings instance;

        static this()
        {
            MusicStrings.instance = new MusicStrings();
        }

        public this()
        {
            this.jfields_MusicStrings();
        }

        public void jfields_MusicStrings()
        {
            this.SONG_EXTRA = "SONG";
            this.LEFT_VOLUME = "LEFT_VOLUME";
            this.RIGHT_VOLUME = "RIGHT_VOLUME";
        }
    

        public static MusicStrings getInstance()
        {
        return MusicStrings.instance;
        }
    }
}

