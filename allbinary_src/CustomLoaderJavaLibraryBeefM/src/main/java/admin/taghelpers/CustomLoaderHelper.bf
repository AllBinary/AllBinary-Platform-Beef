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

    public class CustomLoaderHelper
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;

        public void jfields_CustomLoaderHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_CustomLoaderHelper();
        }
    

        public this()
        {
            this.jfields_CustomLoaderHelper();
        }
    

        public virtual String getWebappPath()
        {
        {
            return URLGLOBALS.getWebappPath();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return null;
        }
        }
    

        public virtual void setWebappPath(String path)
        {
        {
            AppUrlGlobals urlGlobals = new AppUrlGlobals();
            urlGlobals.setWebappPath(path);
            URLGLOBALS.init(urlGlobals);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setWebappPath()", e);
            }
        }
        }
    }
}

