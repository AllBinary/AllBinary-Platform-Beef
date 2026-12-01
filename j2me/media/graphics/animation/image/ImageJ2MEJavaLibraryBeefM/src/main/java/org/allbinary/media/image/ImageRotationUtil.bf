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

    public class ImageRotationUtil
    {
        public int32 anchor;
        public static ImageRotationUtil instance;

        static this()
        {
            ImageRotationUtil.instance = new ImageRotationUtil();
        }

        public void jfields_ImageRotationUtil()
        {
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public static ImageRotationUtil getInstance()
        {
        return ImageRotationUtil.instance;
        }
    

        public this()
        {
            this.jfields_ImageRotationUtil();
        }
    

        public virtual Image createRotatedImage(Image originalImage, int32 rotationInDegrees)
        {
        return originalImage;
        }
    }
}

