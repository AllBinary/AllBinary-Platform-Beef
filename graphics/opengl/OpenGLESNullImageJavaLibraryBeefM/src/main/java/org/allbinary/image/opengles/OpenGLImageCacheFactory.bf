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

    public class OpenGLImageCacheFactory
    {
        public static ImageCache IMAGE_CACHE;

        static this()
        {
            OpenGLImageCacheFactory.IMAGE_CACHE = ImageCache.NULL_IMAGE_CACHE;
        }

        public this()
        {
        }
    

        public static ImageCache getInstance()
        {
        return OpenGLImageCacheFactory.IMAGE_CACHE;
        }
    

        public static void init()
        {
        if (OpenGLImageCacheFactory.IMAGE_CACHE == null)
        {
        }
        }
    }
}

