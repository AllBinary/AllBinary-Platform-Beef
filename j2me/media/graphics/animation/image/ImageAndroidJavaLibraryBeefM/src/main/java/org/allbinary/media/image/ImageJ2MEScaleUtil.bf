// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2023 AllBinary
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

    public class ImageJ2MEScaleUtil
    {
        public static ImageJ2MEScaleUtil instance;

        static this()
        {
            ImageJ2MEScaleUtil.instance = new ImageJ2MEScaleUtil();
        }
    

        public static ImageJ2MEScaleUtil getInstance()
        {
        return ImageJ2MEScaleUtil.instance;
        }
    

        public this()
        {
        }
    

        public virtual Image[] scaleArray(Image[] images, int32 width, int32 height)
        {
        for (int32 index = 0; index < ((int32)images.Count); index++)
        {
            Image image = images[index];
            images[index] = ImageScaleUtil.getInstance().createImage2(GameFeatureImageCacheFactory.getInstance(), image, (((float)(width))) / 2, ((float)(image.getWidth())), ((float)(height)), ((float)(image.getHeight())), false);
        }
        return images;
        }
    

        public virtual Image scale(Image image, int32 width, int32 height)
        {
        return ImageScaleUtil.getInstance().createImage2(GameFeatureImageCacheFactory.getInstance(), image, ((float)(width)), ((float)(image.getWidth())), ((float)(height)), ((float)(image.getHeight())), false);
        }
    }
}

