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

    public class PlatformBitmapBase
    {
        public int32 alpha;
        public BasicColor basicColor;
        public static PlatformBitmapBase NULL_PLATFORM_BITMAP_BASE;

        static this()
        {
            PlatformBitmapBase.NULL_PLATFORM_BITMAP_BASE = new PlatformBitmapBase();
        }

        public this()
        {
            this.jfields_PlatformBitmapBase();
        }

        public void jfields_PlatformBitmapBase()
        {
            this.alpha = 255;
            this.basicColor = BasicColorFactory.getInstance().NULL_COLOR;
        }
    

        public virtual int32 getWidth()
        {
        return 0;
        }
    

        public virtual int32 getHeight()
        {
        return 0;
        }
    

        public virtual Image getImage()
        {
        return NullImage.NULL_IMAGE;
        }
    }
}

