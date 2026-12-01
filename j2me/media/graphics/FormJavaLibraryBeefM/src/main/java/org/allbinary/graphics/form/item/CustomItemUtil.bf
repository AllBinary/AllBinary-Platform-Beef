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

    public class CustomItemUtil
    {
        public ABCustomItem[] CUSTOM_ITEM_ARRAY;
        public static CustomItemUtil instance;

        static this()
        {
            CustomItemUtil.instance = new CustomItemUtil();
        }

        public this()
        {
            this.jfields_CustomItemUtil();
        }

        public void jfields_CustomItemUtil()
        {
            this.CUSTOM_ITEM_ARRAY = new ABCustomItem[0];
        }
    

        public static CustomItemUtil getInstance()
        {
        return CustomItemUtil.instance;
        }
    }
}

