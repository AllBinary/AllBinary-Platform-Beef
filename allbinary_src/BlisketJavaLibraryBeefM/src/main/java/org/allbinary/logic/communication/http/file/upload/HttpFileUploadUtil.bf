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

    public class HttpFileUploadUtil
    {
        public LogUtil logUtil;
        public static HttpFileUploadUtil instance;

        static this()
        {
            HttpFileUploadUtil.instance = new HttpFileUploadUtil();
        }

        public void jfields_HttpFileUploadUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static HttpFileUploadUtil getInstance()
        {
        return HttpFileUploadUtil.instance;
        }
    

        public this()
        {
            this.jfields_HttpFileUploadUtil();
        }
    

        public virtual bool isValid(Object anyType)
        {
        if ((anyType != null) && (!(((anyType is String)))))
        {
            if ((anyType is FileItem))
            {
                return true;
            }
            else
            {
                { JR.Throw(new JException(JR.cat("Object Not Instance Of FileItem but is: ", JR.str(ClassUtil.viewAll(anyType, CommonSeps.getInstance().NEW_LINE))))); return default; }
            }
        }
        return false;
        }
    

        public static void log(FileItemStream fileItem)
        {
        LogUtil logUtil = LogUtil.getInstance();
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        stringBuffer.append_("FileItem Log:");
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_("Content Type:");
        stringBuffer.append_(fileItem.getContentType());
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_("Field Name:");
        stringBuffer.append_(fileItem.getFieldName());
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_("Name:");
        stringBuffer.append_(fileItem.getName());
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_("Size:");
        stringBuffer.append_(" Not Calculated Yet");
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTP))
        {
            logUtil.putF(JR.toString(stringBuffer), HttpFileUploadUtil.getInstance(), "log()");
        }
        }
    

        public static void log(FileItem fileItem)
        {
        LogUtil logUtil = LogUtil.getInstance();
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        stringBuffer.append_("FileItem Log:");
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_("Content Type:");
        stringBuffer.append_(fileItem.getContentType());
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_("Field Name:");
        stringBuffer.append_(fileItem.getFieldName());
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_("Name:");
        stringBuffer.append_(fileItem.getName());
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_("Size:");
        stringBuffer.appendlong(((int64)(fileItem.getSize())));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            logUtil.putF(JR.toString(stringBuffer), HttpFileUploadUtil.getInstance(), "log()");
        }
        }
    }
}

