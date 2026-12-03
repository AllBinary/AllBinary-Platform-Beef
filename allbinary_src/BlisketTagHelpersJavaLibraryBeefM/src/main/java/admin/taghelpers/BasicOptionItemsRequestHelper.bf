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

    public class BasicOptionItemsRequestHelper : ModifyTable
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public HttpServletRequest request;
        public String id;
        public String optionOneTitle;
        public String defaultOptionItem;
        public String defaultOptionValue;
        public BasicArrayList optionItem;
        public BasicArrayList optionValue;
        public String timeEntered;
        public String lastModified;

        public void jfields_BasicOptionItemsRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_BasicOptionItemsRequestHelper();
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        this.getFormData();
        }
    

        public virtual void getFormData()
        {
        this.optionItem = new BasicArrayListD();
        this.optionValue = new BasicArrayListD();
        this.id = this.request.getParameter(this.basicItemData.ID);
        this.optionOneTitle = this.request.getParameter(BasicOptionItemData.OPTION_ONE_TITLE);
        this.defaultOptionItem = this.request.getParameter(BasicOptionItemData.DEFAULT_OPTION_ITEM);
        this.defaultOptionValue = this.request.getParameter(BasicOptionItemData.DEFAULT_OPTION_VALUE);
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_ONE_ITEM));
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_ONE_VALUE));
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_TWO_ITEM));
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_TWO_VALUE));
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_THREE_ITEM));
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_THREE_VALUE));
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_FOUR_ITEM));
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_FOUR_VALUE));
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_FIVE_ITEM));
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_FIVE_VALUE));
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_SIX_ITEM));
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_SIX_VALUE));
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_SEVEN_ITEM));
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_SEVEN_VALUE));
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_EIGHT_ITEM));
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_EIGHT_VALUE));
        this.optionItem.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_NINE_ITEM));
        this.optionValue.add(this.request.getParameter(BasicOptionItemData.OPTION_ONE_NINE_VALUE));
        this.timeEntered = this.request.getParameter(EntryData.getInstance().TIMECREATED);
        this.lastModified = this.request.getParameter(EntryData.getInstance().LASTMODIFIED);
        }
    

        public HashMap getHashMap()
        {
        HashMap values = StdUtil.getInstance().createHashMap();
        values.put(this.basicItemData.ID, this.id);
        values.put(BasicOptionItemData.OPTION_ONE_ONE_ITEM, this.optionItem.get(0));
        values.put(BasicOptionItemData.OPTION_ONE_ONE_VALUE, this.optionValue.get(0));
        values.put(BasicOptionItemData.OPTION_ONE_TWO_ITEM, this.optionItem.get(1));
        values.put(BasicOptionItemData.OPTION_ONE_TWO_VALUE, this.optionValue.get(1));
        values.put(BasicOptionItemData.OPTION_ONE_THREE_ITEM, this.optionItem.get(2));
        values.put(BasicOptionItemData.OPTION_ONE_THREE_VALUE, this.optionValue.get(2));
        values.put(BasicOptionItemData.OPTION_ONE_FOUR_ITEM, this.optionItem.get(3));
        values.put(BasicOptionItemData.OPTION_ONE_FOUR_VALUE, this.optionValue.get(3));
        values.put(BasicOptionItemData.OPTION_ONE_FIVE_ITEM, this.optionItem.get(4));
        values.put(BasicOptionItemData.OPTION_ONE_FIVE_VALUE, this.optionValue.get(4));
        values.put(BasicOptionItemData.OPTION_ONE_SIX_ITEM, this.optionItem.get(5));
        values.put(BasicOptionItemData.OPTION_ONE_SIX_VALUE, this.optionValue.get(5));
        values.put(BasicOptionItemData.OPTION_ONE_SEVEN_ITEM, this.optionItem.get(6));
        values.put(BasicOptionItemData.OPTION_ONE_SEVEN_VALUE, this.optionValue.get(6));
        values.put(BasicOptionItemData.OPTION_ONE_EIGHT_ITEM, this.optionItem.get(7));
        values.put(BasicOptionItemData.OPTION_ONE_EIGHT_VALUE, this.optionValue.get(7));
        values.put(BasicOptionItemData.OPTION_ONE_NINE_ITEM, this.optionItem.get(8));
        values.put(BasicOptionItemData.OPTION_ONE_NINE_VALUE, this.optionValue.get(8));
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
            int32 size = this.optionValue.size();
            for (int32 index = 0; index < size; index++)
            {
                values.add(this.optionValue.get(index));
                values.add(this.optionItem.get(index));
            }
            values.add(time);
            values.add(time);
            BasicOptionItemsEntityFactory.getInstance().getBasicOptionItemsEntityInstance().insert(values);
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
            BasicOptionItemsEntityFactory.getInstance().getBasicOptionItemsEntityInstance().delete_(this.id);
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
            String success = "Update Pricing Successful";
            HashMap values = this.getHashMap();
            BasicOptionItemsEntityFactory.getInstance().getBasicOptionItemsEntityInstance().update(values);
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

