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

    public class NoSound : Sound
    {
        public static NoSound instance;

        static this()
        {
            NoSound.instance = new NoSound();
        }
    

        public static NoSound getInstance()
        {
        return NoSound.instance;
        }
    

        public this() : base(StringUtil.getInstance().EMPTY_STRING)
        {
        
        this.setPlayerP(NoPlayer.NO_PLAYER);
        }
    }
}

