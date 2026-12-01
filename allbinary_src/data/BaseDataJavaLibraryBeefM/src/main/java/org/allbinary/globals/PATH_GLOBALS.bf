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

    public class PATH_GLOBALS
    {
        public String DATA_PATH;
        public String INIT_PATH;
        public String VIEWS_PATH;
        public String LOG_PATH;
        public String BACKUP_PATH;
        public static PATH_GLOBALS instance;

        static this()
        {
            PATH_GLOBALS.instance = new PATH_GLOBALS();
        }
    

        public static PATH_GLOBALS getInstance()
        {
        return PATH_GLOBALS.instance;
        }
    

        public this()
        {
        StringMaker stringBuffer = new StringMaker();
        AbPathData abPathData = AbPathData.getInstance();
        stringBuffer.append_("data");
        stringBuffer.append_(abPathData.SEPARATOR);
        this.DATA_PATH = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(this.DATA_PATH);
        stringBuffer.append_(CommonStrings.getInstance().INIT);
        stringBuffer.append_(abPathData.SEPARATOR);
        this.INIT_PATH = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(this.DATA_PATH);
        stringBuffer.append_("log");
        stringBuffer.append_(abPathData.SEPARATOR);
        this.LOG_PATH = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(this.DATA_PATH);
        stringBuffer.append_("backup");
        stringBuffer.append_(abPathData.SEPARATOR);
        this.BACKUP_PATH = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(this.INIT_PATH);
        stringBuffer.append_("views");
        stringBuffer.append_(abPathData.SEPARATOR);
        this.VIEWS_PATH = JR.toString(stringBuffer);
        }
    }
}

