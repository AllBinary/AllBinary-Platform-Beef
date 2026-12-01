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

    public class FREEBLISKET_PATH_GLOBALS
    {
        public String INSTALLPATH;
        public String XSLPATH;
        public String TEMPLATEPATH;
        public String STYLEPATH;
        public String THEMEPATH;
        public String DBINITPATH;
        public String LINEDATAPATH;
        public String CONFIGURATIONPATH;
        public String USERCONFIGURATIONPATH;
        public String CONTEXTCONFIGURATIONPATH;
        public String LICENSEERRORPAGE;
        public String ERRORPAGE;
        public static FREEBLISKET_PATH_GLOBALS instance;

        static this()
        {
            FREEBLISKET_PATH_GLOBALS.instance = new FREEBLISKET_PATH_GLOBALS();
        }

        public void jfields_FREEBLISKET_PATH_GLOBALS()
        {
            this.TEMPLATEPATH = JR.cat("template", JR.str(AbPathData.getInstance().SEPARATOR));
            this.STYLEPATH = JR.cat(JR.cat(JR.str(this.TEMPLATEPATH), "style"), JR.str(AbPathData.getInstance().SEPARATOR));
            this.THEMEPATH = JR.cat(JR.cat(JR.str(this.STYLEPATH), "theme"), JR.str(AbPathData.getInstance().SEPARATOR));
            this.DBINITPATH = JR.cat(JR.cat(JR.str(PATH_GLOBALS.getInstance().INIT_PATH), "db"), JR.str(AbPathData.getInstance().SEPARATOR));
            this.LINEDATAPATH = JR.cat(JR.cat(JR.str(PATH_GLOBALS.getInstance().INIT_PATH), "lineData"), JR.str(AbPathData.getInstance().SEPARATOR));
            this.LICENSEERRORPAGE = "LicensingError.jsp";
            this.ERRORPAGE = "Error.jsp";
        }
    

        public static FREEBLISKET_PATH_GLOBALS getInstance()
        {
        return FREEBLISKET_PATH_GLOBALS.instance;
        }
    

        public this()
        {
            this.jfields_FREEBLISKET_PATH_GLOBALS();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("install");
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        this.INSTALLPATH = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(PATH_GLOBALS.getInstance().INIT_PATH);
        stringBuffer.append_("views");
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        this.XSLPATH = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(this.XSLPATH);
        stringBuffer.append_("configuration");
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        this.CONFIGURATIONPATH = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(this.CONFIGURATIONPATH);
        stringBuffer.append_("user");
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        this.USERCONFIGURATIONPATH = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(this.CONFIGURATIONPATH);
        stringBuffer.append_("context");
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        this.CONTEXTCONFIGURATIONPATH = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        }
    }
}

