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

    public class ResourceUtil
    {
        public LogUtil logUtil;
        public static Object classLoader;
        public static ResourceUtil instance;

        static this()
        {
            ResourceUtil.classLoader = NullUtil.getInstance().NULL_OBJECT;
            ResourceUtil.instance = new ResourceUtil();
        }

        public void jfields_ResourceUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static ResourceUtil getInstance()
        {
        return ResourceUtil.instance;
        }
    

        public this()
        {
            this.jfields_ResourceUtil();
        }
    

        public virtual void setLoadingPaths(String path, String ext)
        {
        this.logUtil.putF(CommonStrings.getInstance().NOT_IMPLEMENTED, this, "setLoadingPaths");
        }
    

        public virtual void setClassLoader(ClassLoader classLoader)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_("Resource Loader: ").append_(JR.getClass(classLoader))), this, "setClassLoader");
        ResourceUtil.classLoader = classLoader;
        }
    

        public virtual InputStream getResourceAsStream(String resource)
        {
        InputStream inputStream = this.getResourceAsStreamAtStart(resource, 2);
        if (inputStream == null)
        {
            inputStream = this.getResourceAsStreamAtStart(resource, 1);
            if (inputStream == null)
            {
                { JR.Throw(new JException(JR.toString(new StringMaker().append_("Unable to obtain: ").append_(resource)))); return default; }
            }
        }
        return inputStream;
        }
    

        public InputStream getResourceAsStreamAtStart(String resource, int32 startIndex)
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        int32 index = JString.indexOf(resource, commonSeps.COLON);
        String resourcePath = JString.substring(resource, index + startIndex);
        InputStream inputStream = JR.getResourceAsStream(resourcePath);
        if (inputStream != null)
        {
            return inputStream;
        }
        ClassLoader classLoader = ((ClassLoader)(Object)(ResourceUtil.classLoader));
        inputStream = classLoader.getResourceAsStream(resourcePath);
        if (inputStream != null)
        {
            return inputStream;
        }
        inputStream = Thread.currentThread().getContextClassLoader().getResourceAsStream(resourcePath);
        if (inputStream != null)
        {
            return inputStream;
        }
        return inputStream;
        }
    

        public virtual void addResource(String resource, Object value)
        {
        }
    }
}

