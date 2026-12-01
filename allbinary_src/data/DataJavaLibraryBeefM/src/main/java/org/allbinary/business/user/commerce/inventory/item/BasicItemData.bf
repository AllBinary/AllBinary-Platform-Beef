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

    public class BasicItemData
    {
        public String ITEM;
        public String TOTAL;
        public String ID;
        public String NUMBER;
        public String INBASKETS;
        public String WEIGHT;
        public String NEWORUSED;
        public String SUMMARY;
        public String DISTRIBUTOR;
        public String IDUSEDBYDISTRIBUTOR;
        public String PRODUCEDBY;
        public String PRODUCTIONDATE;
        public String STARTPRODUCTIONDATE;
        public String DESCRIPTION;
        public String KEYWORDS;
        public String CATEGORY;
        public String TYPE;
        public String IMAGE;
        public String SMALLIMAGE;
        public String MEDIUMIMAGE;
        public String LARGEIMAGE;
        public String PRICE;
        public String COMMENT;
        public String CUSTOMS;
        public String DOWNLOADS;
        public String GROUPS;
        public String OPTIONS;
        public String PERMISSIONS;
        public String SPECIALS;
        public static BasicItemData instance;

        static this()
        {
            BasicItemData.instance = new BasicItemData();
        }

        public this()
        {
            this.jfields_BasicItemData();
        }

        public void jfields_BasicItemData()
        {
            this.ITEM = "BASICITEM";
            this.TOTAL = "BASICITEM_TOTAL";
            this.ID = "BASICITEM_ID";
            this.NUMBER = "BASICITEM_NUMBER";
            this.INBASKETS = "BASICITEM_IN_BASKETS";
            this.WEIGHT = "BASICITEM_WEIGHT";
            this.NEWORUSED = "BASICITEM_NEW_OR_USED";
            this.SUMMARY = "BASICITEM_SUMMARY";
            this.DISTRIBUTOR = "BASICITEM_DISTRIBUTOR";
            this.IDUSEDBYDISTRIBUTOR = "BASICITEM_IDUSEDBYDISTRIBUTOR";
            this.PRODUCEDBY = "BASICITEM_PRODUCEDBY";
            this.PRODUCTIONDATE = "BASICITEM_PRODUCTIONDATE";
            this.STARTPRODUCTIONDATE = "BASICITEM_STARTPRODUCTIONDATE";
            this.DESCRIPTION = "BASICITEM_DESCRIPTION";
            this.KEYWORDS = "BASICITEM_KEYWORDS";
            this.CATEGORY = "BASICITEM_CATEGORY";
            this.TYPE = "BASICITEM_TYPE";
            this.IMAGE = "BASICITEM_IMG";
            this.SMALLIMAGE = "BASICITEM_SMALL_IMG";
            this.MEDIUMIMAGE = "BASICITEM_MEDIUM_IMG";
            this.LARGEIMAGE = "BASICITEM_LARGE_IMG";
            this.PRICE = "BASICITEM_PRICE";
            this.COMMENT = "BASICITEM_COMMENT";
            this.CUSTOMS = "BASICITEM_CUSTOMS";
            this.DOWNLOADS = "BASICITEM_DOWNLOADS";
            this.GROUPS = "BASICITEM_GROUPS";
            this.OPTIONS = "BASICITEM_OPTIONS";
            this.PERMISSIONS = "BASICITEM_PERMISSIONS";
            this.SPECIALS = "BASICITEM_SPECIALS";
        }
    

        public static BasicItemData getInstance()
        {
        return BasicItemData.instance;
        }
    }
}

