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

    public class ExplosionBasicSound : CompositeSound
    {
        public static Sound soundInterface;

        static this()
        {
            ExplosionBasicSound.soundInterface = new ExplosionBasicSound();
        }
    

        public this() : base("resource:/wav/explosion.wav")
        {
        
        }
    

        public static Sound getInstance()
        {
        return ExplosionBasicSound.soundInterface;
        }
    }
}

