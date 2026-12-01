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

    public class AlphaBaseProcessor
    {
        public static AlphaBaseProcessor instance;

        static this()
        {
            AlphaBaseProcessor.instance = new AlphaBaseProcessor();
        }

        public this()
        {
        }
    

        public static AlphaBaseProcessor getInstance()
        {
        return AlphaBaseProcessor.instance;
        }
    

        public virtual void setAlpha(ImageModifierUtil imageModifierUtil, Image originalImage, Image imageToShow, int32 alpha)
        {
        }
    }
}

