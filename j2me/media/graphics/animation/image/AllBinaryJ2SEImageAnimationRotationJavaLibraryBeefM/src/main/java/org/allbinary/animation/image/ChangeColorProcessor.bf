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

    public class ChangeColorProcessor : ModifierBaseProcessor
    {
        public static ChangeColorProcessor instanceC;

        static this()
        {
            ChangeColorProcessor.instanceC = new ChangeColorProcessor();
        }

        public this()
        {
        }
    

        public static ChangeColorProcessor getInstance()
        {
        return ChangeColorProcessor.instanceC;
        }
    

        public override void updateColor(ImageModifierUtil imageModifierUtil, Image originalImage, Image imageToShow, int32 index, BasicColor basicColor)
        {
        imageModifierUtil.changeColor(originalImage, imageToShow, index, basicColor);
        }
    }
}

