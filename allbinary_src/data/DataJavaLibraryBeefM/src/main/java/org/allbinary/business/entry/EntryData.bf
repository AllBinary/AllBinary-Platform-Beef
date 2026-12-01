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

    public class EntryData
    {
        public String ID;
        public String ENCRYPTION;
        public String TIMECREATED;
        public String LASTMODIFIED;
        public String DEFAULT;
        public String SPECIAL;
        public String ENABLE;
        public String YES;
        public String NO;
        public static EntryData instance;

        static this()
        {
            EntryData.instance = new EntryData();
        }

        public void jfields_EntryData()
        {
            this.ID = "ENTRY_ID";
            this.ENCRYPTION = "ENTRY_ENCRYPTION";
            this.TIMECREATED = "ENTRY_TIMECREATED";
            this.LASTMODIFIED = "ENTRY_LASTMODIFIED";
            this.DEFAULT = "ENTRY_DEFAULT";
            this.SPECIAL = "ENTRY_SPECIAL";
            this.ENABLE = "ENTRY_ENABLE";
            this.YES = "Yes";
            this.NO = "No";
        }
    

        public static EntryData getInstance()
        {
        return EntryData.instance;
        }
    

        public this()
        {
            this.jfields_EntryData();
        }
    }
}

