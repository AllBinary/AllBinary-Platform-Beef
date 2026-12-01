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

    public class DbConnectionInfo : DatabaseConnectionInfoInterface
    {
        public String jdbcDriver;
        public String name;
        public String userName;
        public String password;
        public String schema;
        public String server;
        public String port;
        public String url;
        public String host;
        public String SCHEMA_SEP;
        public String USER_NAME_KEY;
        public String PASSWORD_KEY;

        public void jfields_DbConnectionInfo()
        {
            this.SCHEMA_SEP = "://";
            this.USER_NAME_KEY = "?user=";
            this.PASSWORD_KEY = "&password=";
        }
    

        public this()
        {
            this.jfields_DbConnectionInfo();
        }
    

        public void updateUrl()
        {
        this.updateHost();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.getHost());
        stringBuffer.append_(this.getName());
        stringBuffer.append_(this.getUserNameKey());
        stringBuffer.append_(this.getUserName());
        stringBuffer.append_(this.getPasswordKey());
        stringBuffer.append_(this.getPassword());
        this.url = JR.toString(stringBuffer);
        }
    

        public virtual String getUrl()
        {
        return this.url;
        }
    

        public virtual String getJdbcDriver()
        {
        return this.jdbcDriver;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual String getUserName()
        {
        return this.userName;
        }
    

        public virtual String getPassword()
        {
        return this.password;
        }
    

        public void updateHost()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.getSchema());
        stringBuffer.append_(this.SCHEMA_SEP);
        stringBuffer.append_(this.getServer());
        if ((this.getPort() != null) && (JString.length(this.getPort()) > 1))
        {
            stringBuffer.append_(CommonSeps.getInstance().COLON);
            stringBuffer.append_(this.getPort());
        }
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        this.host = JR.toString(stringBuffer);
        }
    

        public virtual String getHost()
        {
        return this.host;
        }
    

        public virtual String getSchema()
        {
        return this.schema;
        }
    

        public virtual String getServer()
        {
        return this.server;
        }
    

        public virtual String getPort()
        {
        return this.port;
        }
    

        public virtual void setJdbcDriver(String value)
        {
        this.jdbcDriver = value;
        }
    

        public virtual void setName(String value)
        {
        this.name = value;
        this.updateUrl();
        }
    

        public virtual void setUserName(String value)
        {
        this.userName = value;
        this.updateUrl();
        }
    

        public virtual void setPassword(String value)
        {
        this.password = value;
        this.updateUrl();
        }
    

        public virtual void setSchema(String value)
        {
        this.schema = value;
        this.updateUrl();
        }
    

        public virtual void setServer(String value)
        {
        this.server = value;
        this.updateUrl();
        }
    

        public virtual void setPort(String value)
        {
        this.port = value;
        this.updateUrl();
        }
    

        public String getUserNameKey()
        {
        return this.USER_NAME_KEY;
        }
    

        public String getPasswordKey()
        {
        return this.PASSWORD_KEY;
        }
    }
}

