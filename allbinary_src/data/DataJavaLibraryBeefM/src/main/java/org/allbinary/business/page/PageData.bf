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

    public class PageData
    {
        public String NAME;
        public static PageData instance;

        static this()
        {
            PageData.instance = new PageData();
        }

        public void jfields_PageData()
        {
            this.NAME = "PAGE_NAME";
        }
    

        public static PageData getInstance()
        {
        return PageData.instance;
        }
    

        public this()
        {
            this.jfields_PageData();
        }
    }
}

