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

    public class StoreFrontData
    {
        public String CANCEL;
        public String SELECT;
        public String INSTALL;
        public String INSTALL_COMPLETE;
        public String NAME;
        public String CURRENTHOSTNAME;
        public String CURRENTHOSTNAMEPATH;
        public String CURRENTHOMEHOSTNAME;
        public String CURRENTHOMEHOSTNAMEPATH;
        public String HOMEHOSTNAME;
        public String HOMEHOSTNAMEPATH;
        public String HOSTNAME;
        public String HOSTNAMEPATH;
        public String TESTHOMEHOSTNAME;
        public String TESTHOMEHOSTNAMEPATH;
        public String TESTHOSTNAME;
        public String TESTHOSTNAMEPATH;
        public String IMAGEPATH;
        public String STATICPATH;
        public String CATEGORYPATH;
        public String INVENTORYCONTROL;
        public String CONFIGURATION;
        public String SUBSTORES;
        public String TAGLOCATION;
        public String PACKAGELOCATION;
        public String FTP;
        public String FTPPATH;
        public String FTPUSERNAME;
        public String FTPPASSWORD;
        public String TESTFTP;
        public String TESTFTPPATH;
        public String TESTFTPUSERNAME;
        public String TESTFTPPASSWORD;
        public String SELECTSTORENAME;
        public static StoreFrontData instance;

        static this()
        {
            StoreFrontData.instance = new StoreFrontData();
        }

        public this()
        {
            this.jfields_StoreFrontData();
        }

        public void jfields_StoreFrontData()
        {
            this.CANCEL = "Cancel Store Front";
            this.SELECT = "Select Store Front";
            this.INSTALL = "Install Store Front";
            this.INSTALL_COMPLETE = "Install Store Front Complete";
            this.NAME = "STOREFRONT_NAME";
            this.CURRENTHOSTNAME = "STOREFRONT_CURRENTHOSTNAME";
            this.CURRENTHOSTNAMEPATH = "STOREFRONT_CURRENTHOSTNAMEPATH";
            this.CURRENTHOMEHOSTNAME = "STOREFRONT_CURRENTHOMEHOSTNAME";
            this.CURRENTHOMEHOSTNAMEPATH = "STOREFRONT_CURRENTHOMEHOSTNAMEPATH";
            this.HOMEHOSTNAME = "STOREFRONT_HOMEHOSTNAME";
            this.HOMEHOSTNAMEPATH = "STOREFRONT_HOMEHOSTNAMEPATH";
            this.HOSTNAME = "STOREFRONT_HOSTNAME";
            this.HOSTNAMEPATH = "STOREFRONT_HOSTNAMEPATH";
            this.TESTHOMEHOSTNAME = "STOREFRONT_TESTHOMEHOSTNAME";
            this.TESTHOMEHOSTNAMEPATH = "STOREFRONT_TESTHOMEHOSTNAMEPATH";
            this.TESTHOSTNAME = "STOREFRONT_TESTHOSTNAME";
            this.TESTHOSTNAMEPATH = "STOREFRONT_TESTHOSTNAMEPATH";
            this.IMAGEPATH = "STOREFRONT_IMAGEPATH";
            this.STATICPATH = "STOREFRONT_STATICPATH";
            this.CATEGORYPATH = "STOREFRONT_CATEGORYPATH";
            this.INVENTORYCONTROL = "STOREFRONT_INVENTORYCONTROL";
            this.CONFIGURATION = "STOREFRONT_CONFIGURATION";
            this.SUBSTORES = "STOREFRONT_SUBSTORES";
            this.TAGLOCATION = "STOREFRONT_TAGLOCATION";
            this.PACKAGELOCATION = "STOREFRONT_PACKAGELOCATION";
            this.FTP = "STOREFRONT_FTP";
            this.FTPPATH = "STOREFRONT_FTPPATH";
            this.FTPUSERNAME = "STOREFRONT_FTPUSERNAME";
            this.FTPPASSWORD = "STOREFRONT_FTPPASSWORD";
            this.TESTFTP = "STOREFRONT_TESTFTP";
            this.TESTFTPPATH = "STOREFRONT_TESTFTPPATH";
            this.TESTFTPUSERNAME = "STOREFRONT_TESTFTPUSERNAME";
            this.TESTFTPPASSWORD = "STOREFRONT_TESTFTPPASSWORD";
            this.SELECTSTORENAME = "STOREFRONT_SELECTSTORENAME";
        }
    

        public static StoreFrontData getInstance()
        {
        return StoreFrontData.instance;
        }
    }
}

