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

    public class HttpRequestUtil
    {
        public static HttpRequestUtil instance;

        static this()
        {
            HttpRequestUtil.instance = new HttpRequestUtil();
        }
    

        public static HttpRequestUtil getInstance()
        {
        return HttpRequestUtil.instance;
        }
    

        public this()
        {
        }
    

        public virtual int32 getLastSeparatorIndex(String requestPath)
        {
        int32 beginIndex = JString.lastIndexOf(requestPath, AbPathData.getInstance().SEPARATOR);
        if (beginIndex < 0)
        {
            beginIndex = JString.lastIndexOf(requestPath, "\\");
        }
        return beginIndex;
        }
    

        public virtual String generateFileName(String requestPath)
        {
        int32 beginIndex = this.getLastSeparatorIndex(requestPath);
        if (beginIndex < 0)
        {
            return requestPath;
        }
        else
        {
            return JString.substring(requestPath, beginIndex + 1);
        }
        }
    }
}

