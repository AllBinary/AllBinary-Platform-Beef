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
        public String path;
        public String ext;
        public static ResourceUtil instance;

        static this()
        {
            ResourceUtil.instance = new ResourceUtil();
        }

        public void jfields_ResourceUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.path = StringUtil.getInstance().EMPTY_STRING;
            this.ext = StringUtil.getInstance().EMPTY_STRING;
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
        this.path = path;
        this.ext = ext;
        }
    

        public virtual void setClassLoader(ClassLoader classLoader)
        {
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
        InputStream inputStream = new FileInputStream(JR.toString(new StringMaker().append_(this.path).append_(resource).append_(this.ext)));
        if (inputStream != null)
        {
            int8[] byteArray = new int8[inputStream.available()];
            StreamUtil.getInstance().getByteArray(inputStream, new ByteArrayOutputStream(), byteArray);
            return new ByteArrayInputStream(byteArray);
        }
        return inputStream;
        }
    

        public virtual void addResource(String resource, Object value)
        {
        }
    }
}

