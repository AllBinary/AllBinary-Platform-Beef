// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class SoundStrings
    {
        public String STOP_ALL;
        public String CLOSE_ALL;
        public String SOUND;
        public String INIT_SOUND;
        public String STOPPING_SOUND;
        public String CLOSING_SOUND;
        public static SoundStrings instance;

        static this()
        {
            SoundStrings.instance = new SoundStrings();
        }

        public this()
        {
            this.jfields_SoundStrings();
        }

        public void jfields_SoundStrings()
        {
            this.STOP_ALL = "stopAll";
            this.CLOSE_ALL = "closeAll";
            this.SOUND = " Sound: ";
            this.INIT_SOUND = "Initializing Sound: ";
            this.STOPPING_SOUND = "Stopping Sound: ";
            this.CLOSING_SOUND = "Closing Sound: ";
        }
    

        public static SoundStrings getInstance()
        {
        return SoundStrings.instance;
        }
    }
}

