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

    public class ImageModifierUtil
    {
        public static ImageModifierUtil instance;

        static this()
        {
            ImageModifierUtil.instance = new ImageModifierUtil();
        }

        public this()
        {
        }
    

        public static ImageModifierUtil getInstanceOrCreate()
        {
        return ImageModifierUtil.instance;
        }
    

        public virtual void setColor(Image unusedOriginalImage, Image image, int32 imageIndex, BasicColor basicColor)
        {
        }
    

        public virtual void changeColor(Image unusedOriginalImage, Image image, int32 imageIndex, BasicColor basicColor)
        {
        }
    

        public virtual void setAlpha(Image originalImage, Image image, int32 imageIndex, int32 alphaInt)
        {
        }
    

        public virtual Image[] getImageArray(Image[] originalImageArray)
        {
        return originalImageArray;
        }
    

        public virtual void handleImage(Image[] imageArray, int32 index, Image image)
        {
        }
    

        public virtual void reset()
        {
        }
    }
}

