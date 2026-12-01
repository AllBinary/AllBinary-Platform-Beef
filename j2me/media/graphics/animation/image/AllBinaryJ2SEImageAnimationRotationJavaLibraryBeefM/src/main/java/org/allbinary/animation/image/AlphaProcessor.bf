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

    public class AlphaProcessor : ModifierBaseProcessor
    {
        public static AlphaProcessor instanceC;

        static this()
        {
            AlphaProcessor.instanceC = new AlphaProcessor();
        }

        public this()
        {
        }
    

        public static AlphaProcessor getInstance()
        {
        return AlphaProcessor.instanceC;
        }
    

        public override void updateAlpha(ImageModifierUtil imageModifierUtil, Image originalImage, Image imageToShow, int32 index, int32 alpha)
        {
        imageModifierUtil.setAlpha(originalImage, imageToShow, index, alpha);
        }
    }
}

