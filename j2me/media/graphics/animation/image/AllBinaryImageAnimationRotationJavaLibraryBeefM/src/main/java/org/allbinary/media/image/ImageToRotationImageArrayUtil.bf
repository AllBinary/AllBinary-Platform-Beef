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

    public class ImageToRotationImageArrayUtil
    {
        public static ImageToRotationImageArrayUtil instance;

        static this()
        {
            ImageToRotationImageArrayUtil.instance = new ImageToRotationImageArrayUtil();
        }
    

        public static ImageToRotationImageArrayUtil getInstance()
        {
        return ImageToRotationImageArrayUtil.instance;
        }
    

        public this()
        {
        }
    

        public virtual Image[] generate(Image image, int32 angleIncrement, int32 totalAngle)
        {
        ImageRotationUtil imageRotationUtil = ImageRotationUtil.getInstance();
        int32 totalFrames = totalAngle / angleIncrement;
        Image[] imageArray = new Image[totalFrames];
        imageArray[0] = image;
        for (int32 index = 1; index < totalFrames; index++)
        {
            imageArray[index] = imageRotationUtil.createRotatedImage(image, index * angleIncrement);
        }
        return imageArray;
        }
    }
}

