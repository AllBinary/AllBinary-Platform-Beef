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

    public class BaseImageLoadingProcessor
    {
        public static BaseImageLoadingProcessor instance;

        static this()
        {
            BaseImageLoadingProcessor.instance = new BaseImageLoadingProcessor();
        }

        public this()
        {
        }
    

        public static BaseImageLoadingProcessor getInstance()
        {
        return BaseImageLoadingProcessor.instance;
        }
    

        public virtual void runTask()
        {
        }
    }
}

