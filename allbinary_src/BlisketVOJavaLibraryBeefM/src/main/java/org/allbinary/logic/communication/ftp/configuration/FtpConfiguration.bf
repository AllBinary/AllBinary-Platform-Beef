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

    public class FtpConfiguration : FtpConfigurationInterface
    {
        public String ftpServer;
        public String ftpPath;
        public String ftpUserName;
        public String ftpPassword;
    

        public this()
        {
        }
    

        public this(HashMap hashMap)
        {
        this.ftpServer = ((String)(Object)(hashMap.get(FtpConfigurationData.SERVER)));
        this.ftpPath = ((String)(Object)(hashMap.get(FtpConfigurationData.PATH)));
        this.ftpUserName = ((String)(Object)(hashMap.get(FtpConfigurationData.USERNAME)));
        this.ftpPassword = ((String)(Object)(hashMap.get(FtpConfigurationData.PASSWORD)));
        }
    

        public virtual String getServer()
        {
        return this.ftpServer;
        }
    

        public virtual String getPath()
        {
        return this.ftpPath;
        }
    

        public virtual String getUserName()
        {
        return this.ftpUserName;
        }
    

        public virtual String getPassword()
        {
        return this.ftpPassword;
        }
    

        public virtual void setServer(String value)
        {
        this.ftpServer = value;
        }
    

        public virtual void setPath(String value)
        {
        this.ftpPath = value;
        }
    

        public virtual void setUserName(String value)
        {
        this.ftpUserName = value;
        }
    

        public virtual void setPassword(String value)
        {
        this.ftpPassword = value;
        }
    }
}

