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

    public class XmlOptionItemsRequestHelper : ModifyTable
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public HttpServletRequest request;
        public String id;
        public String xmlFileStatus;
        public String optionXmlFile;
        public String timeEntered;
        public String lastModified;

        public void jfields_XmlOptionItemsRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_XmlOptionItemsRequestHelper();
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        this.getFormData();
        }
    

        public virtual void getFormData()
        {
        this.id = this.request.getParameter(this.basicItemData.ID);
        this.xmlFileStatus = this.request.getParameter(XmlOptionItemData.XML_FILE_STATUS);
        this.optionXmlFile = this.request.getParameter(XmlOptionItemData.OPTION_XML_FILE);
        this.timeEntered = this.request.getParameter(EntryData.getInstance().TIMECREATED);
        this.lastModified = this.request.getParameter(EntryData.getInstance().LASTMODIFIED);
        }
    

        public HashMap getHashMap()
        {
        HashMap values = StdUtil.getInstance().createHashMap();
        values.put(this.basicItemData.ID, this.id);
        values.put(XmlOptionItemData.XML_FILE_STATUS, this.xmlFileStatus);
        values.put(XmlOptionItemData.OPTION_XML_FILE, this.optionXmlFile);
        Calendar calendar = Calendar.getInstance();
        String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
        values.put(EntryData.getInstance().LASTMODIFIED, time);
        return values;
        }
    

        public override String insert()
        {
        {
            Calendar calendar = Calendar.getInstance();
            String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
            BasicArrayList values = new BasicArrayListD();
            values.add(this.id);
            values.add(this.xmlFileStatus);
            values.add(this.optionXmlFile);
            values.add(time);
            values.add(time);
            XmlOptionItemsEntityFactory.getInstance().getXmlOptionItemsEntityInstance().insert(values);
            String success = JR.cat(JR.cat("Successfully inserted ", JR.str(this.id)), " into items table");
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "insert()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = JR.cat(JR.cat("Failed to insert ", JR.str(this.id)), " into items table");
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "inserts()", e);
            }
            return error;
        }
        }
    

        public override String delete_()
        {
        {
            XmlOptionItemsEntityFactory.getInstance().getXmlOptionItemsEntityInstance().delete_(this.id);
            String success = "Successfully deleted";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "delete()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to delete";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e);
            }
            return error;
        }
        }
    

        public override String update()
        {
        {
            String success = "Update Successful";
            HashMap values = this.getHashMap();
            XmlOptionItemsEntityFactory.getInstance().getXmlOptionItemsEntityInstance().update(values);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(JR.toString(new StringMaker().append_(this.id).append_(CommonSeps.getInstance().SPACE).append_(success)), this, "update()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = JR.cat("Failed to update: ", JR.str(this.id));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error;
        }
        }
    }
}

