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

    public class AnimationFactorySpriteScaleUtil
    {
        public ImageCache imageCache;
        public ImageScaleUtil imageScaleUtil;
        public OpenGLUtil openGLUtil;
        public J2SEMath j2seMath;
        public OpenGLESImageExclusionUtil openGLESImageExclusionUtil;
        public static AnimationFactorySpriteScaleUtil instance;

        static this()
        {
            AnimationFactorySpriteScaleUtil.instance = new AnimationFactorySpriteScaleUtil();
        }

        public this()
        {
            this.jfields_AnimationFactorySpriteScaleUtil();
        }

        public void jfields_AnimationFactorySpriteScaleUtil()
        {
            this.imageCache = ImageCacheFactory.getInstance();
            this.imageScaleUtil = ImageScaleUtil.getInstance();
            this.openGLUtil = OpenGLUtil.getInstance();
            this.j2seMath = J2SEMath.getInstance();
            this.openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance();
        }
    

        public static AnimationFactorySpriteScaleUtil getInstance()
        {
        return AnimationFactorySpriteScaleUtil.instance;
        }
    

        public virtual Sprite createImage(Image image, int32 width, int32 height, int32 scaleWidth, int32 scaleHeight)
        {
        SpriteFactory spriteFactory = SpriteFactory.getInstance();
        Sprite sprite = null;
        Image scaledImage = null;
        if ((scaleWidth != 0) && (scaleHeight != 0))
        {
            float scaleX = (((float)(scaleWidth))) / (((float)(width)));
            float scaleY = (((float)(scaleHeight))) / (((float)(height)));
            if (((scaleX == 1.0f) && (scaleY == 1.0f)) || ((scaleX == 0.0f) || (scaleY == 0.0f)))
            {
                scaledImage = this.openGLUtil.addImage(image);
                sprite = spriteFactory.createSprite(scaledImage, width, height);
            }
            else
            {
                if (this.openGLESImageExclusionUtil.isCustomScaling(image))
                {
                    int32 width2 = this.j2seMath.round((scaleWidth) - 0.5f);
                    int32 height2 = this.j2seMath.round((scaleHeight) - 0.5f);
                    int32 multiplesOf16Width = width2 / 16;
                    int32 by16Width = multiplesOf16Width * 16;
                    scaleX = (((float)(by16Width))) / width;
                    int32 multiplesOf16Height = height2 / 16;
                    int32 by16Height = multiplesOf16Height * 16;
                    scaleY = (((float)(by16Height))) / height;
                    if (scaleWidth < width)
                    {
                        scaleX = scaleX * 2.35f;
                    }
                    if (scaleHeight < height)
                    {
                        scaleY = scaleY * 2.35f;
                    }
                }
                scaledImage = this.imageScaleUtil.createImage2(this.imageCache, image, scaleX, 1.0f, scaleY, 1.0f, true);
                sprite = spriteFactory.createSprite(scaledImage, JR.d2i((width * scaleX)), JR.d2i((height * scaleY)));
            }
        }
        else
        {
            scaledImage = this.openGLUtil.addImage(image);
            sprite = spriteFactory.createSprite(scaledImage, width, height);
        }
        return sprite;
        }
    }
}

