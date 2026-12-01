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
        public Paint paint;

        public this()
        {
            this.jfields_ImageModifierUtil();
        }

        public void jfields_ImageModifierUtil()
        {
            this.paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        }
    

        public static ImageModifierUtil getInstanceOrCreate()
        {
        return new ImageModifierUtil();
        }
    

        public virtual void setColor(Image unusedOriginalImage, Image image, int32 imageIndex, BasicColor basicColor)
        {
        this.paint.setColorFilter(new PorterDuffColorFilter(basicColor.intValue(), PorterDuff.Mode.SRC_IN));
        }
    

        public virtual void changeColor(Image unusedOriginalImage, Image image, int32 imageIndex, BasicColor basicColor)
        {
        this.paint.setColorFilter(new PorterDuffColorFilter(basicColor.intValue(), PorterDuff.Mode.SRC_IN));
        }
    

        public virtual void setAlpha(Image originalImage, Image image, int32 imageIndex, int32 alphaInt)
        {
        if (alphaInt != this.paint.getAlpha())
        {
            this.paint.setAlpha(alphaInt);
        }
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

