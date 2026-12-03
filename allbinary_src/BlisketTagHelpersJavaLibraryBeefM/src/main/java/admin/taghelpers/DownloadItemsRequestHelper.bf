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

    public class DownloadItemsRequestHelper : ModifyTable
    {
        public LogUtil logUtil;
        public DownloadableItem downloadableItem;

        public void jfields_DownloadItemsRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_DownloadItemsRequestHelper();
        HelperTag inventoryTag = ((HelperTag)(Object)(hashMap.get(AbTagData.PARENT)));
        InventoryItemViewParentTagHelper inventoryItemViewParentTagHelper = InventoryItemViewParentTagHelper.getInstance();
        DownloadableInventoryItemView downloadableInventoryItemView = inventoryItemViewParentTagHelper.getDownloadableInventoryItemView(inventoryTag);
        this.downloadableItem = downloadableInventoryItemView.getDownloadableItem();
        }
    

        public override String insert()
        {
        {
            BasicArrayList vector = this.downloadableItem.toVector();
            DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance().insert(vector);
            String success = JR.cat(JR.cat("Successfully inserted ", JR.str(this.downloadableItem.getId())), " into downloaditems table");
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "insert()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = JR.cat(JR.cat("Failed to insert ", JR.str(this.downloadableItem.getId())), " into downloaditems table");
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
            DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance().delete_(this.downloadableItem.getId());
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
            HashMap values = this.downloadableItem.toHashMap();
            DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance().update(values);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(JR.cat(JR.cat(JR.str(this.downloadableItem.getId()), JR.str(CommonSeps.getInstance().SPACE)), JR.str(success)), this, "update()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = JR.cat("Failed to update: ", JR.str(this.downloadableItem.getId()));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error;
        }
        }
    }
}

