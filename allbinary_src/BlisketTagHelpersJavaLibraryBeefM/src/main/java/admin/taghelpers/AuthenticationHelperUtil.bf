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

    public class AuthenticationHelperUtil
    {
        public LogUtil logUtil;
        public static AuthenticationHelperUtil instance;

        static this()
        {
            AuthenticationHelperUtil.instance = new AuthenticationHelperUtil();
        }

        public this()
        {
            this.jfields_AuthenticationHelperUtil();
        }

        public void jfields_AuthenticationHelperUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static AuthenticationHelperUtil getInstance()
        {
        return AuthenticationHelperUtil.instance;
        }
    

        public bool isAuthorized(AuthenticationHelper authenticationHelper, String filePath)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
        {
            this.logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().START), JR.str(filePath)), this, "isAuthorized()");
        }
        int32 endIndex = HttpRequestUtil.getInstance().getLastSeparatorIndex(filePath);
        AbPath fullPath = new AbPath(JR.cat(JR.str(URLGLOBALS.getWebappPath()), JR.str(JString.substring(filePath, 0, endIndex))), StringUtil.getInstance().EMPTY_STRING);
        HttpFilePermissions downloadFilePermissions = new HttpFilePermissions(fullPath);
        BasicArrayList userRoles = downloadFilePermissions.getUserRoles();
        UserRole userRole = authenticationHelper.getRole();
        BasicUserRole basicUserRole = userRole.getBasicUserRole();
        if (userRoles.contains(basicUserRole))
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF("Authorized", this, "isAuthorized()");
            }
            return true;
        }
        else
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Not Authorized: ", JR.str(JR.toString(basicUserRole))), this, "isAuthorized()");
            }
            return false;
        }
        }
    }
}

