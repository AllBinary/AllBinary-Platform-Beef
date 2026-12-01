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

    public class BlisketServletUtil
    {
        public static BlisketServletUtil instance;

        static this()
        {
            BlisketServletUtil.instance = new BlisketServletUtil();
        }

        public this()
        {
        }
    

        public static BlisketServletUtil getInstance()
        {
        return BlisketServletUtil.instance;
        }
    

        public virtual void init(HttpServletRequest request)
        {
        AppUrlGlobals urlGlobals = new AppUrlGlobals();
        urlGlobals.setWebappPath(request.getServletContext().getRealPath(AbPathData.getInstance().SEPARATOR));
        URLGLOBALS.init(urlGlobals);
        WebappClassLoaderInfo.setLoader(ClassLoader.getSystemClassLoader());
        }
    }
}

