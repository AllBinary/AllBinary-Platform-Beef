// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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

    public class ImageCreationUtil
    {
        public static ImageCreationUtil instance;

        static this()
        {
            ImageCreationUtil.instance = new ImageCreationUtil();
        }
    

        public static ImageCreationUtil getInstance()
        {
        return ImageCreationUtil.instance;
        }
    

        public this()
        {
        }
    

        public virtual Image createImageWH(int32 width, int32 height)
        {
        Image image = GameFeatureImageCacheFactory.getInstance().get(JR.getClass(this), width, height);
        return image;
        }
    

        public virtual Image createImage(int32 width, int32 height, float maxScaleX, float maxScaleY)
        {
        Image image = GameFeatureImageCacheFactory.getInstance().get(JR.getClass(this), (JR.d2i((width * maxScaleX))) + 1, (JR.d2i((height * maxScaleY))) + 1);
        return image;
        }
    }
}

