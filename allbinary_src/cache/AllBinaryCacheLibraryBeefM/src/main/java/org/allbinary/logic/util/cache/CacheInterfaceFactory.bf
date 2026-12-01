// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2007 AllBinary 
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

    public class CacheInterfaceFactory
    {
    

        public this()
        {
        }
    

        public static CacheInterface getInstance(CacheType cacheType, CachePolicy cachePolicy)
        {
        { JR.Throw(new JException(JR.cat("No such ", JR.str(JR.toString(cacheType))))); return default; }
        }
    }
}

