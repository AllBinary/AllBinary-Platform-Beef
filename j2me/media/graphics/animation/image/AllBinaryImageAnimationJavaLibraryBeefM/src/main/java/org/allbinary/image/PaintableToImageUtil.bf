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

    public class PaintableToImageUtil
    {
        public static PaintableToImageUtil instance;

        static this()
        {
            PaintableToImageUtil.instance = new PaintableToImageUtil();
        }

        public this()
        {
        }
    

        public static Image getImage(PaintableInterface paintableInterface, int32 width, int32 height)
        {
        Image image = GameFeatureImageCacheFactory.getInstance().get(JR.getClass(PaintableToImageUtil.instance), width, height);
        Graphics graphics = image.getGraphics();
        paintableInterface.paint(graphics);
        return image;
        }
    }
}

