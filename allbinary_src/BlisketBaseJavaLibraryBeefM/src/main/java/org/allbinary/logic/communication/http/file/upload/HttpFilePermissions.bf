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

    public class HttpFilePermissions
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public AbFile file;
        public BasicArrayList userRoles;

        public void jfields_HttpFilePermissions()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.userRoles = new BasicArrayListD();
        }
    

        public this(AbPath fullPath)
        {
            this.jfields_HttpFilePermissions();
        this.file = AbFile.createAbFileFromAbPath(new AbPath(fullPath.toFileSystemString(), FileUploadData.getInstance().FILE));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
        {
            this.logUtil.putF(JR.cat("Loading Privileges: ", JR.str(fullPath.toFileSystemString())), this, this.commonStrings.CONSTRUCTOR);
        }
        if (this.isFile())
        {
            this.userRoles.add(BasicUserRoleFactory.getInstance().ADMINISTRATOR);
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
        {
            this.logUtil.putF(JR.cat("User Roles: ", JR.str(this.userRoles)), this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public virtual bool isFile()
        {
        return this.file.isFile();
        }
    

        public virtual BasicArrayList getUserRoles()
        {
        return this.userRoles;
        }
    }
}

