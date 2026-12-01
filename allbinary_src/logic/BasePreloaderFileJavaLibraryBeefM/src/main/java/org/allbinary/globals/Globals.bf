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

    public class Globals
    {
        public LogUtil logUtil;
        public static Globals instance;

        static this()
        {
            Globals.instance = new Globals();
        }

        public void jfields_Globals()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static Globals getInstance()
        {
        return Globals.instance;
        }
    

        public this()
        {
            this.jfields_Globals();
        }
    

        public virtual void init(ClassLoader classLoader, String pathString)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        AppUrlGlobals appUrlGlobals = new AppUrlGlobals();
        appUrlGlobals.setWebappPath(pathString);
        URLGLOBALS.init(appUrlGlobals);
        WebappClassLoaderInfo.setLoader(classLoader);
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Setting Up AllBinary System Configuration Args: ");
        stringBuffer.append_(pathString);
        stringBuffer.append_(" ClassLoader: ");
        stringBuffer.append_(JR.getClass(classLoader));
        this.logUtil.putF(JR.toString(stringBuffer), this, commonStrings.INIT);
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (stringValidationUtil.isEmpty(pathString))
        {
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_("No Path Provided. Using Process Path: ");
            stringBuffer.append_(pathString);
            stringBuffer.append_(CommonSeps.getInstance().SPACE);
            stringBuffer.append_(CommonSeps.getInstance().EQUALS);
            stringBuffer.append_(CommonSeps.getInstance().SPACE);
            stringBuffer.append_(URLGLOBALS.getWebappPath());
            this.logUtil.putF(JR.toString(stringBuffer), this, commonStrings.INIT);
        }
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_("Webapp Path Set To: ");
        stringBuffer.append_(URLGLOBALS.getWebappPath());
        this.logUtil.putF(JR.toString(stringBuffer), this, commonStrings.INIT);
        }
    }
}

