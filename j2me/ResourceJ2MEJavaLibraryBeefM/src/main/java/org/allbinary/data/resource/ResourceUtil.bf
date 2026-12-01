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
        public static ResourceUtil instance;

        static this()
        {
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
    

        public virtual InputStream getResourceAsStream(String resource)
        {
        InputStream inputStream = JR.getResourceAsStream(resource);
        if (inputStream == null)
        {
            inputStream = this.getResourceAsStreamAtStart(resource, 2);
            if (inputStream == null)
            {
                inputStream = this.getResourceAsStreamAtStart(resource, 1);
                if (inputStream == null)
                {
                    StringMaker stringMaker = new StringMaker();
                    int32 index = JString.lastIndexOf(resource, (int32)(((char16)'/')));
                    String resourcePath = JString.substring(resource, index + 1);
                    inputStream = JR.getResourceAsStream(resourcePath);
                    if (inputStream == null)
                    {
                        resourcePath = JString.substring(resource, index);
                        inputStream = JR.getResourceAsStream(resourcePath);
                        if (inputStream == null)
                        {
                            String RES = "res";
                            resourcePath = JR.toString(stringMaker.append_(RES).append_(JString.substring(resource, index)));
                            inputStream = JR.getResourceAsStream(resourcePath);
                            if (inputStream == null)
                            {
                                stringMaker.delete_(0, stringMaker.length());
                                resourcePath = JR.toString(stringMaker.append_("/").append_(RES).append_(JString.substring(resource, index)));
                                inputStream = JR.getResourceAsStream(resourcePath);
                                String COLON = CommonSeps.getInstance().COLON;
                                if (inputStream == null)
                                {
                                    stringMaker.delete_(0, stringMaker.length());
                                    resourcePath = JR.toString(stringMaker.append_(RES).append_(COLON).append_(JString.substring(resource, index)));
                                    inputStream = JR.getResourceAsStream(resourcePath);
                                    if (inputStream == null)
                                    {
                                        stringMaker.delete_(0, stringMaker.length());
                                        resourcePath = JR.toString(stringMaker.append_(RES).append_(COLON).append_(JString.substring(resource, index + 1)));
                                        inputStream = JR.getResourceAsStream(resourcePath);
                                        if (inputStream == null)
                                        {
                                            String RESOURCE_STRING = "resource";
                                            stringMaker.delete_(0, stringMaker.length());
                                            resourcePath = JR.toString(stringMaker.append_(RESOURCE_STRING).append_(COLON).append_(JString.substring(resource, index)));
                                            inputStream = JR.getResourceAsStream(resourcePath);
                                            if (inputStream == null)
                                            {
                                                stringMaker.delete_(0, stringMaker.length());
                                                resourcePath = JR.toString(stringMaker.append_(RESOURCE_STRING).append_(COLON).append_(JString.substring(resource, index + 1)));
                                                inputStream = JR.getResourceAsStream(resourcePath);
                                                if (inputStream == null)
                                                {
                                                    stringMaker.delete_(0, stringMaker.length());
                                                    { JR.Throw(new JException(JR.toString(stringMaker.append_("Unable to obtain: ").append_(resource)))); return default; }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        return inputStream;
        }
    

        public InputStream getResourceAsStreamAtStart(String resource, int32 startIndex)
        {
        StringMaker stringMaker = new StringMaker();
        int32 index = JString.indexOf(resource, CommonSeps.getInstance().COLON);
        String resourcePath = JString.substring(resource, index + startIndex);
        InputStream inputStream = JR.getResourceAsStream(resourcePath);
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

