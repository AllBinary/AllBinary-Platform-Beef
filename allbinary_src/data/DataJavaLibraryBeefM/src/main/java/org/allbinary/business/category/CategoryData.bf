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

    public class CategoryData
    {
        public String PARENT;
        public String NAME;
        public String PATH;
        public String LABEL;
        public String VIEW;
        public String LEVEL;
        public String REQUEST;
        public String ROOTCATEGORY;
        public String UNCRYPTED_EXTENSION;
        public String ENCRYPTED_EXTENSION;
        public static CategoryData instance;

        static this()
        {
            CategoryData.instance = new CategoryData();
        }

        public void jfields_CategoryData()
        {
            this.PARENT = "CATEGORY_PARENT";
            this.NAME = "CATEGORY_NAME";
            this.PATH = "CATEGORY_PATH";
            this.LABEL = "CATEGORY_LABEL";
            this.VIEW = "CATEGORY_VIEW_CATEGORY";
            this.LEVEL = "CATEGORY_LEVEL";
            this.REQUEST = "request";
            this.ROOTCATEGORY = "Category";
            this.UNCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().UNCRYPTED_EXTENSION;
            this.ENCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().ENCRYPTED_EXTENSION;
        }
    

        public static CategoryData getInstance()
        {
        return CategoryData.instance;
        }
    

        public this()
        {
            this.jfields_CategoryData();
        }
    }
}

