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

    public class XslData
    {
        public String NAME;
        public String ROOT_IMPORT_URI;
        public static XslData instance;

        static this()
        {
            XslData.instance = new XslData();
        }

        public void jfields_XslData()
        {
            this.NAME = "XSL_NAME";
            this.ROOT_IMPORT_URI = "ROOT_IMPORT_URI";
        }
    

        public static XslData getInstance()
        {
        return XslData.instance;
        }
    

        public this()
        {
            this.jfields_XslData();
        }
    }
}

