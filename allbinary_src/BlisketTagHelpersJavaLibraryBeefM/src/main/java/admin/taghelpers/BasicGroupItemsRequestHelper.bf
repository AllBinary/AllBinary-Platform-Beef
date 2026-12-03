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

    public class BasicGroupItemsRequestHelper : ModifyTable
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public HttpServletRequest request;
        public String id;
        public String itemOne;
        public String itemTwo;
        public String itemThree;
        public String itemFour;
        public String itemFive;
        public String itemSix;
        public String itemSeven;
        public String itemEight;
        public String itemNine;
        public String itemTen;
        public String timeEntered;
        public String lastModified;

        public void jfields_BasicGroupItemsRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_BasicGroupItemsRequestHelper();
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        this.getFormData();
        }
    

        public virtual void getFormData()
        {
        this.id = this.request.getParameter(this.basicItemData.ID);
        this.itemOne = this.request.getParameter(BasicGroupItemData.ITEM_ONE);
        this.itemTwo = this.request.getParameter(BasicGroupItemData.ITEM_TWO);
        this.itemThree = this.request.getParameter(BasicGroupItemData.ITEM_THREE);
        this.itemFour = this.request.getParameter(BasicGroupItemData.ITEM_FOUR);
        this.itemFive = this.request.getParameter(BasicGroupItemData.ITEM_FIVE);
        this.itemSix = this.request.getParameter(BasicGroupItemData.ITEM_SIX);
        this.itemSeven = this.request.getParameter(BasicGroupItemData.ITEM_SEVEN);
        this.itemEight = this.request.getParameter(BasicGroupItemData.ITEM_EIGHT);
        this.itemNine = this.request.getParameter(BasicGroupItemData.ITEM_NINE);
        this.itemTen = this.request.getParameter(BasicGroupItemData.ITEM_TEN);
        this.timeEntered = this.request.getParameter(EntryData.getInstance().TIMECREATED);
        this.lastModified = this.request.getParameter(EntryData.getInstance().LASTMODIFIED);
        }
    

        public HashMap getHashMap()
        {
        HashMap values = StdUtil.getInstance().createHashMap();
        values.put(this.basicItemData.ID, this.id);
        values.put(BasicGroupItemData.ITEM_ONE, this.itemOne);
        values.put(BasicGroupItemData.ITEM_TWO, this.itemTwo);
        values.put(BasicGroupItemData.ITEM_THREE, this.itemThree);
        values.put(BasicGroupItemData.ITEM_FOUR, this.itemFour);
        values.put(BasicGroupItemData.ITEM_FIVE, this.itemFive);
        values.put(BasicGroupItemData.ITEM_SIX, this.itemSix);
        values.put(BasicGroupItemData.ITEM_SEVEN, this.itemSeven);
        values.put(BasicGroupItemData.ITEM_EIGHT, this.itemEight);
        values.put(BasicGroupItemData.ITEM_NINE, this.itemNine);
        values.put(BasicGroupItemData.ITEM_TEN, this.itemTen);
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
            values.add(this.itemOne);
            values.add(this.itemTwo);
            values.add(this.itemThree);
            values.add(this.itemFour);
            values.add(this.itemFive);
            values.add(this.itemSix);
            values.add(this.itemSeven);
            values.add(this.itemEight);
            values.add(this.itemNine);
            values.add(this.itemTen);
            values.add(time);
            values.add(time);
            BasicGroupItemsEntityFactory.getInstance().getBasicGroupItemsEntityInstance().insert(values);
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
            BasicGroupItemsEntityFactory.getInstance().getBasicGroupItemsEntityInstance().delete_(this.id);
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
            BasicGroupItemsEntityFactory.getInstance().getBasicGroupItemsEntityInstance().update(values);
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

