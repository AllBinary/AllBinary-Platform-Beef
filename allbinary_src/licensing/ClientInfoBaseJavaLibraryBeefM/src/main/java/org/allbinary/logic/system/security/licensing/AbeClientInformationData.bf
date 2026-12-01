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

    public class AbeClientInformationData
    {
        public String KEY;
        public String NAME;
        public String VERSION;
        public String SPECIALNAME;
        public String LICENSEID;
        public String LICENSE_TYPE;
        public String PREVIOUSLICENSEID;
        public String OSNAME;
        public String OSARCH;
        public String OSVERSION;
        public String OS;
        public String HARDWARE;
        public String LICENSESERVERS;
        public String NEWLICENSE;
        public String ISNEW;
        public String SPECIAL;
        public static AbeClientInformationData instance;

        static this()
        {
            AbeClientInformationData.instance = new AbeClientInformationData();
        }

        public void jfields_AbeClientInformationData()
        {
            this.KEY = "KEY";
            this.NAME = "NAME";
            this.VERSION = "VERSION";
            this.SPECIALNAME = "SPECIALNAME";
            this.LICENSEID = "LICENSEID";
            this.LICENSE_TYPE = "LICENSETYPE";
            this.PREVIOUSLICENSEID = "PREVIOUSLICENSEID";
            this.OSNAME = "OSNAME";
            this.OSARCH = "OSARCH";
            this.OSVERSION = "OSVERSION";
            this.OS = "OS";
            this.HARDWARE = "HARDWARE";
            this.LICENSESERVERS = "LICENSESERVERS";
            this.NEWLICENSE = "NEWLICENSE";
            this.ISNEW = "ISNEW";
            this.SPECIAL = "SPECIAL";
        }
    

        public static AbeClientInformationData getInstance()
        {
        return AbeClientInformationData.instance;
        }
    

        public this()
        {
            this.jfields_AbeClientInformationData();
        }
    }
}

