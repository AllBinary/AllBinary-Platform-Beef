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

    public class InventoryRequestHelper : ModifyTable
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public ItemInterface itemInterface;

        public void jfields_InventoryRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
        }
    

        public this(HashMap propertiesHashMap, PageContext pageContext)
        {
            this.jfields_InventoryRequestHelper();
        HelperTag inventoryTag = ((HelperTag)(Object)(propertiesHashMap.get(AbTagData.PARENT)));
        InventoryItemView itemView = InventoryItemViewParentTagHelper.getInstance().getInventoryItemView(inventoryTag);
        this.itemInterface = itemView.getItemInterface();
        }
    

        public override String insert()
        {
        {
            TableMappingInterface dataMappingInterface = ((TableMappingInterface)(Object)(this.getItemInterface()));
            BasicArrayList values = dataMappingInterface.toVector();
            InventoryEntityFactory.getInstance().getInventoryEntityInstance().insert(values);
            String success = "Successfully Added Product";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "insert()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to add item to Inventory";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insert()", e);
            }
            return error;
        }
        }
    

        public override String delete_()
        {
        {
            TableMappingInterface dataMappingInterface = ((TableMappingInterface)(Object)(this.getItemInterface()));
            String id = ((String)(Object)(dataMappingInterface.getKey()));
            InventoryEntityFactory.getInstance().getInventoryEntityInstance().deleteWhere(this.basicItemData.ID, id);
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Successfully Removed the item with ");
            stringBuffer.append_(this.basicItemData.ID);
            stringBuffer.append_("=");
            stringBuffer.append_(id);
            stringBuffer.append_(" from to the Inventory table");
            String success = JR.toString(stringBuffer);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, this.tagStrings.DO_START_TAG);
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to remove item with from Inventory";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.tagStrings.DO_START_TAG, e);
            }
            return error;
        }
        }
    

        public override String update()
        {
        {
            this.delete_();
            this.insert();
            String success = "Item Successfully Updated";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "update()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed To Update Item";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error;
        }
        }
    

        public virtual ItemInterface getItemInterface()
        {
        return this.itemInterface;
        }
    }
}

