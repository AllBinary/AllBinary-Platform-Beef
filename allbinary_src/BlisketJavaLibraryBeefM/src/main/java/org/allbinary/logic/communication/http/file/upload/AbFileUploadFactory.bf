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

    public class AbFileUploadFactory
    {
        public LogUtil logUtil;
        public static AbFileUploadFactory instance;

        static this()
        {
            AbFileUploadFactory.instance = new AbFileUploadFactory();
        }

        public void jfields_AbFileUploadFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static AbFileUploadFactory getInstance()
        {
        return AbFileUploadFactory.instance;
        }
    

        public this()
        {
            this.jfields_AbFileUploadFactory();
        }
    

        public virtual List getFileItemStreamList(HttpServletRequest httpServletRequest)
        {
        {
            AbFileUpload fileUpload = new AbFileUpload(new AbFileItemFactory());
            FileItemIterator iterator = fileUpload.getItemIterator(httpServletRequest);
            List items = new ArrayList();
            while (iterator.hasNext())
            {
                FileItemStream fileItemStream = iterator.next();
                HttpFileUploadUtil.log(fileItemStream);
                AbFileItem fileItem = new AbFileItem(fileItemStream.getName(), fileItemStream.getFieldName(), FileItemUtil.getInstance().getBytes(fileItemStream));
                items.add(fileItem);
            }
            return items;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, "get()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual List getFileItemList(HttpServletRequest httpServletRequest)
        {
        {
            AbFileUpload abFileUpload = new AbFileUpload(new AbFileItemFactory());
            return abFileUpload.parseRequest(httpServletRequest);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPERROR))
            {
                this.logUtil.put(commonStrings.EXCEPTION, this, "get()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

