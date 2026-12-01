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

    public class ScaleBaseProcessor
    {
        public static ScaleBaseProcessor instance;

        static this()
        {
            ScaleBaseProcessor.instance = new ScaleBaseProcessor();
        }

        public this()
        {
        }
    

        public static ScaleBaseProcessor getInstance()
        {
        return ScaleBaseProcessor.instance;
        }
    

        public virtual void update(Image originalImage, Image[] originalImageArray, Image[] imageToShowArray, int32 index, float scaleX, float scaleY, float maxScaleX, float maxScaleY)
        {
        }
    }
}

