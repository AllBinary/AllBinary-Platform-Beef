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

    public class PlatformTextureBaseFactory
    {
        public CommonStrings commonStrings;
        public static PlatformTextureBaseFactory NULL_PLATFORM_TEXTURE_BASE_FACTORY;

        static this()
        {
            PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY = new PlatformTextureBaseFactory();
        }

        public this()
        {
            this.jfields_PlatformTextureBaseFactory();
        }

        public void jfields_PlatformTextureBaseFactory()
        {
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public virtual void load(GL10 gl, int32 target, int32 level, Image image, int32 border, bool flip)
        {
        }
    }
}

