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

    public class AppUrlGlobals : UrlGlobalsInterface
    {
        public String path;
        public static AppUrlGlobals NULL_APP_URL_GLOBALS;

        static this()
        {
            AppUrlGlobals.NULL_APP_URL_GLOBALS = new AppUrlGlobals();
        }

        public this()
        {
            this.jfields_AppUrlGlobals();
        }

        public void jfields_AppUrlGlobals()
        {
            this.path = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public override bool isTestingMode()
        {
        return false;
        }
    

        public override String getWebappPath()
        {
        return this.path;
        }
    

        public virtual void setWebappPath(String path)
        {
        this.path = path;
        if (!((JString.endsWith(this.path, "\\") || JString.endsWith(this.path, "/"))))
        {
            this.path = JR.cat(JR.str(this.path), "\\");
        }
        }
    

        public override String getTestHtmlPath()
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public override String getMainPath()
        {
        return this.path;
        }
    }
}

