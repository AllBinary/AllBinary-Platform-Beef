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

    public class SetColorProcessor : ModifierBaseProcessor
    {
        public static SetColorProcessor instanceC;

        static this()
        {
            SetColorProcessor.instanceC = new SetColorProcessor();
        }

        public this()
        {
        }
    

        public static SetColorProcessor getInstance()
        {
        return SetColorProcessor.instanceC;
        }
    

        public override void updateColor(ImageModifierUtil imageModifierUtil, Image originalImage, Image imageToShow, int32 index, BasicColor basicColor)
        {
        imageModifierUtil.setColor(originalImage, imageToShow, index, basicColor);
        }
    }
}

