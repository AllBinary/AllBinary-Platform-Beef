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

    public class WebAppUrlGlobals : UrlGlobalsInterface
    {
        public String path;
        public bool isWebappPathSet;

        public this()
        {
            this.jfields_WebAppUrlGlobals();
        }

        public void jfields_WebAppUrlGlobals()
        {
            this.isWebappPathSet = false;
        }
    

        public override bool isTestingMode()
        {
        return InitInfo.getInstance().isTesting();
        }
    

        public override String getWebappPath()
        {
        return this.path;
        }
    

        public virtual void setWebappPath(String path)
        {
            var path = path;
        path = path;
        this.isWebappPathSet = true;
        }
    

        public override String getTestHtmlPath()
        {
        return InitInfo.getInstance().getTestHtmlPath();
        }
    

        public override String getMainPath()
        {
        String mainPath = InitInfo.getInstance().getMainPath();
        if (!(StringValidationUtil.getInstance().isEmpty(mainPath)))
        {
            return mainPath;
        }
        else if (this.isWebappPathSet)
        {
            return this.getWebappPath();
        }
        else
        {
            { JR.Throw(new JException("Webapp Path is not set")); return default; }
        }
        }
    }
}

