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

    public class WebappClassLoaderInfo
    {
        public static Object classLoader;

        static this()
        {
            WebappClassLoaderInfo.classLoader = NullUtil.getInstance().NULL_OBJECT;
        }
    

        public this()
        {
        }
    

        public static void setLoader(ClassLoader classLoader)
        {
        WebappClassLoaderInfo.classLoader = classLoader;
        }
    

        public static ClassLoader getLoader()
        {
        return ((ClassLoader)(Object)(WebappClassLoaderInfo.classLoader));
        }
    }
}

