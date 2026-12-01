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

    public class TransformInfoHttpContext : TransformInfoHttp
    {
        public LogUtil logUtil;

        public void jfields_TransformInfoHttpContext()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap databaseHashMap, HashMap propertiesHashMap, PageContext pageContext) : base(databaseHashMap, propertiesHashMap, pageContext)
        {
            this.jfields_TransformInfoHttpContext();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Database HashMap: ");
            stringBuffer.append_(JR.toString(databaseHashMap));
            stringBuffer.append_("\nProperties HashMap: ");
            stringBuffer.append_(JR.toString(propertiesHashMap));
            this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.CONSTRUCTOR);
        }
        this.setStoreName(StringUtil.getInstance().EMPTY_STRING);
        }
    

        public this(HashMap propertiesHashMap, PageContext pageContext) : base(propertiesHashMap, pageContext)
        {
            this.jfields_TransformInfoHttpContext();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Properties HashMap: ", JR.str(JR.toString(propertiesHashMap))), this, this.commonStrings.CONSTRUCTOR);
        }
        this.setStoreName(StringUtil.getInstance().EMPTY_STRING);
        }
    

        public String getPath()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(URLGLOBALS.getMainPath());
        stringBuffer.append_(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH);
        stringBuffer.append_(FREEBLISKET_PATH_GLOBALS.getInstance().INSTALLPATH);
        stringBuffer.append_(this.getStoreName());
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        return JR.toString(stringBuffer);
        }
    

        public override AbPath getTemplateFilePath()
        {
        return new AbPath(this.getPath(), this.getTemplateFile());
        }
    

        public override AbPath getObjectConfigFilePath()
        {
        return new AbPath(this.getPath(), this.getObjectConfigFile());
        }
    

        public override AbPath getDataFilePath()
        {
        return new AbPath(this.getPath(), this.getDataFile());
        }
    }
}

