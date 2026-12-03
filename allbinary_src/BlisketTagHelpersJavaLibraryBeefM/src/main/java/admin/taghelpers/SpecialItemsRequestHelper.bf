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

    public class SpecialItemsRequestHelper : ModifyTable
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public HttpServletRequest request;
        public String id;
        public String enabled;
        public String number;
        public String startTime;
        public String endTime;
        public String price;
        public String timeEntered;
        public String lastModified;

        public void jfields_SpecialItemsRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_SpecialItemsRequestHelper();
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        this.getFormData();
        }
    

        public virtual void getFormData()
        {
        this.id = this.request.getParameter(this.basicItemData.ID);
        this.number = this.request.getParameter(this.basicItemData.NUMBER);
        this.enabled = this.request.getParameter(EntryData.getInstance().ENABLE);
        this.startTime = this.request.getParameter(SpecialItemData.START_TIME);
        this.endTime = this.request.getParameter(SpecialItemData.END_TIME);
        this.price = this.request.getParameter(this.basicItemData.PRICE);
        this.timeEntered = this.request.getParameter(EntryData.getInstance().TIMECREATED);
        this.lastModified = this.request.getParameter(EntryData.getInstance().LASTMODIFIED);
        }
    

        public HashMap getHashMap()
        {
        HashMap values = StdUtil.getInstance().createHashMap();
        values.put(this.basicItemData.ID, this.id);
        values.put(this.basicItemData.NUMBER, this.number);
        values.put(EntryData.getInstance().ENABLE, this.enabled);
        values.put(SpecialItemData.START_TIME, this.startTime);
        values.put(SpecialItemData.END_TIME, this.endTime);
        values.put(this.basicItemData.PRICE, this.price);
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
            values.add(this.number);
            values.add(this.enabled);
            values.add(this.startTime);
            values.add(this.endTime);
            values.add(this.price);
            values.add(time);
            values.add(time);
            SpecialItemsEntityFactory.getInstance().getSpecialItemsEntityInstance().insert(values);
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
            SpecialItemsEntityFactory.getInstance().getSpecialItemsEntityInstance().delete_(this.id);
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
            SpecialItemsEntityFactory.getInstance().getSpecialItemsEntityInstance().update(values);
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

