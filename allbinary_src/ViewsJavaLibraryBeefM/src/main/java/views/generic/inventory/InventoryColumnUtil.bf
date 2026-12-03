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

    public class InventoryColumnUtil
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public static InventoryColumnUtil instance;

        static this()
        {
            InventoryColumnUtil.instance = new InventoryColumnUtil();
        }

        public this()
        {
            this.jfields_InventoryColumnUtil();
        }

        public void jfields_InventoryColumnUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
        }
    

        public static InventoryColumnUtil getInstance()
        {
        return InventoryColumnUtil.instance;
        }
    

        public virtual BasicArrayList getColumnWhereLike(InventoryEntity inventoryEntity, String category, String column)
        {
        this.logUtil.putF(JR.cat("Start Category: ", JR.str(category)), this, "getKeywords");
        BasicArrayList keywords = new BasicArrayListD();
        BasicArrayList vectorOfHashMaps = inventoryEntity.getAllRows();
        int32 size = vectorOfHashMaps.size();
        for (int32 index = 0; index < size; index++)
        {
            HashMap hashMap = ((HashMap)(Object)(vectorOfHashMaps.get(index)));
            String categoryName = ((String)(Object)(hashMap.get(this.basicItemData.CATEGORY)));
            if ((!(StringValidationUtil.getInstance().isEmpty(categoryName))) && JString.startsWith(categoryName, category))
            {
                keywords.add(hashMap.get(column));
            }
        }
        return keywords;
        }
    }
}

