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

    public class ModifierBaseProcessor
    {
        public static ModifierBaseProcessor instance;

        static this()
        {
            ModifierBaseProcessor.instance = new ModifierBaseProcessor();
        }

        public this()
        {
        }
    

        public static ModifierBaseProcessor getInstance()
        {
        return ModifierBaseProcessor.instance;
        }
    

        public virtual void updateColor(ImageModifierUtil imageModifierUtil, Image originalImage, Image imageToShow, int32 index, BasicColor basicColor)
        {
        }
    

        public virtual void updateAlpha(ImageModifierUtil imageModifierUtil, Image originalImage, Image imageToShow, int32 index, int32 alpha)
        {
        }
    }
}

