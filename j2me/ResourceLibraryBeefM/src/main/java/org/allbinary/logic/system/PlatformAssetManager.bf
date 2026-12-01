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

    public class PlatformAssetManager
    {
        public static PlatformAssetManager instance;

        static this()
        {
            PlatformAssetManager.instance = new PlatformAssetManager();
        }

        public this()
        {
        }
    

        public static PlatformAssetManager getInstance()
        {
        return PlatformAssetManager.instance;
        }
    

        public virtual InputStream getResourceAsStream(String resource)
        {
        ResourceUtil resourceUtil = ResourceUtil.getInstance();
        InputStream inputStream = resourceUtil.getResourceAsStream(resource);
        return inputStream;
        }
    }
}

