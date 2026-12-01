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

    public class SpriteFactory : SpriteFactoryInterface
    {
        public LogUtil logUtil;
        public static SpriteFactory instance;

        static this()
        {
            SpriteFactory.instance = new SpriteFactory();
        }

        public this()
        {
            this.jfields_SpriteFactory();
        }

        public void jfields_SpriteFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static SpriteFactory getInstance()
        {
        return SpriteFactory.instance;
        }
    

        public virtual Sprite createSprite(Image image, int32 frameWidth, int32 frameHeight)
        {
        return new Sprite(image, frameWidth, frameHeight, image.getWidth() / frameWidth, image.getHeight() / frameHeight);
        }
    }
}

