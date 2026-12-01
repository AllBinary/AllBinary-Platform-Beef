// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot  
namespace AllBinary
{

    public class SelectBuildingSound : CompositeSound
    {
        public static Sound soundInterface;

        static this()
        {
            SelectBuildingSound.soundInterface = new SelectBuildingSound();
        }
    

        public this() : base("resource:/wav/select_building.wav")
        {
        
        }
    

        public static Sound getInstance()
        {
        return SelectBuildingSound.soundInterface;
        }
    }
}

