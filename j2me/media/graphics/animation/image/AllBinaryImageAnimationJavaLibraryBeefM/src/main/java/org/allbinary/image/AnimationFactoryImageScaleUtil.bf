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

    public class AnimationFactoryImageScaleUtil
    {
        public ImageJ2MEScaleUtil imageScaleUtil;
        public static AnimationFactoryImageScaleUtil instance;

        static this()
        {
            AnimationFactoryImageScaleUtil.instance = new AnimationFactoryImageScaleUtil();
        }

        public this()
        {
            this.jfields_AnimationFactoryImageScaleUtil();
        }

        public void jfields_AnimationFactoryImageScaleUtil()
        {
            this.imageScaleUtil = ImageJ2MEScaleUtil.getInstance();
        }
    

        public static AnimationFactoryImageScaleUtil getInstance()
        {
        return AnimationFactoryImageScaleUtil.instance;
        }
    

        public virtual Image createImage(Image image, int32 width, int32 height, int32 scaleWidth, int32 scaleHeight)
        {
        Image scaledImage = null;
        if ((scaleWidth != 0) && (scaleHeight != 0))
        {
            float scaleX = (((float)(scaleWidth))) / (((float)(width)));
            float scaleY = (((float)(scaleHeight))) / (((float)(height)));
            if (((scaleX == 1.0f) && (scaleY == 1.0f)) || ((scaleX == 0.0f) || (scaleY == 0.0f)))
            {
                scaledImage = image;
            }
            else
            {
                int32 scaledWidth = JR.d2i((scaleX * width));
                int32 scaledHeight = JR.d2i((scaleY * height));
                scaledImage = this.imageScaleUtil.scale(image, scaledWidth, scaledHeight);
            }
        }
        else
        {
            scaledImage = image;
        }
        return scaledImage;
        }
    

        public virtual void processAdjust(BaseImageAnimationFactory baseImageAnimationFactory)
        {
        ScaleProperties scaleProperties = baseImageAnimationFactory.getScalePropertiesP();
        if ((scaleProperties.scaleWidth != 0) && (scaleProperties.scaleHeight != 0))
        {
            AnimationFactoryInitializationVisitor animationFactoryInitializationVisitor = baseImageAnimationFactory.getAnimationFactoryInitializationVisitorP();
            float scaleX = (((float)(scaleProperties.scaleWidth))) / (((float)(animationFactoryInitializationVisitor.width)));
            float scaleY = (((float)(scaleProperties.scaleHeight))) / (((float)(animationFactoryInitializationVisitor.height)));
            if (((scaleX == 1.0f) && (scaleY == 1.0f)) || ((scaleX == 0.0f) || (scaleY == 0.0f)))
            {
            }
            else
            {
                animationFactoryInitializationVisitor.dx = JR.d2i((animationFactoryInitializationVisitor.originalDx * scaleX));
                animationFactoryInitializationVisitor.dy = JR.d2i((animationFactoryInitializationVisitor.originalDy * scaleY));
            }
        }
        else
        {
        }
        }
    }
}

