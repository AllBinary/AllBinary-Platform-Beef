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

    public class InitializerData
    {
        public String DBUSER;
        public String DBPASSWORD;
        public String ADMINJDBCDRIVER;
        public String ADMINSCHEMA;
        public String ADMINSERVER;
        public String ADMINPORT;
        public String CUSTOMERJDBCDRIVER;
        public String CUSTOMERNAME;
        public String CUSTOMERUSERNAME;
        public String CUSTOMERPASSWORD;
        public String CUSTOMERSCHEMA;
        public String CUSTOMERSERVER;
        public String CUSTOMERPORT;
        public String HISTORYJDBCDRIVER;
        public String HISTORYNAME;
        public String HISTORYUSERNAME;
        public String HISTORYPASSWORD;
        public String HISTORYSCHEMA;
        public String HISTORYSERVER;
        public String HISTORYPORT;
        public String LOGJDBCDRIVER;
        public String LOGNAME;
        public String LOGUSERNAME;
        public String LOGPASSWORD;
        public String LOGSCHEMA;
        public String LOGSERVER;
        public String LOGPORT;
        public String INVENTORYJDBCDRIVER;
        public String INVENTORYNAME;
        public String INVENTORYUSERNAME;
        public String INVENTORYPASSWORD;
        public String INVENTORYSCHEMA;
        public String INVENTORYSERVER;
        public String INVENTORYPORT;
        public String STATICPAGESJDBCDRIVER;
        public String STATICPAGESNAME;
        public String STATICPAGESUSERNAME;
        public String STATICPAGESPASSWORD;
        public String STATICPAGESSCHEMA;
        public String STATICPAGESSERVER;
        public String STATICPAGESPORT;
        public static InitializerData instance;

        static this()
        {
            InitializerData.instance = new InitializerData();
        }

        public this()
        {
            this.jfields_InitializerData();
        }

        public void jfields_InitializerData()
        {
            this.DBUSER = "DBUSER";
            this.DBPASSWORD = "DBPASSWORD";
            this.ADMINJDBCDRIVER = "ADMIN_JDBCDRIVER";
            this.ADMINSCHEMA = "ADMINSCHEMA";
            this.ADMINSERVER = "ADMINSERVER";
            this.ADMINPORT = "ADMINPORT";
            this.CUSTOMERJDBCDRIVER = "CUSTOMER_JDBCDRIVER";
            this.CUSTOMERNAME = "CUSTOMERNAME";
            this.CUSTOMERUSERNAME = "CUSTOMERUSERNAME";
            this.CUSTOMERPASSWORD = "CUSTOMERPASSWORD";
            this.CUSTOMERSCHEMA = "CUSTOMERSCHEMA";
            this.CUSTOMERSERVER = "CUSTOMERSERVER";
            this.CUSTOMERPORT = "CUSTOMERPORT";
            this.HISTORYJDBCDRIVER = "HISTORY_JDBCDRIVER";
            this.HISTORYNAME = "HISTORYNAME";
            this.HISTORYUSERNAME = "HISTORYUSERNAME";
            this.HISTORYPASSWORD = "HISTORYPASSWORD";
            this.HISTORYSCHEMA = "HISTORYSCHEMA";
            this.HISTORYSERVER = "HISTORYSERVER";
            this.HISTORYPORT = "HISTORYPORT";
            this.LOGJDBCDRIVER = "LOG_JDBCDRIVER";
            this.LOGNAME = "LOGNAME";
            this.LOGUSERNAME = "LOGUSERNAME";
            this.LOGPASSWORD = "LOGPASSWORD";
            this.LOGSCHEMA = "LOGSCHEMA";
            this.LOGSERVER = "LOGSERVER";
            this.LOGPORT = "LOGPORT";
            this.INVENTORYJDBCDRIVER = "INVENTORY_JDBCDRIVER";
            this.INVENTORYNAME = "INVENTORYNAME";
            this.INVENTORYUSERNAME = "INVENTORYUSERNAME";
            this.INVENTORYPASSWORD = "INVENTORYPASSWORD";
            this.INVENTORYSCHEMA = "INVENTORYSCHEMA";
            this.INVENTORYSERVER = "INVENTORYSERVER";
            this.INVENTORYPORT = "INVENTORYPORT";
            this.STATICPAGESJDBCDRIVER = "STATICPAGES_JDBCDRIVER";
            this.STATICPAGESNAME = "STATICPAGESNAME";
            this.STATICPAGESUSERNAME = "STATICPAGESUSERNAME";
            this.STATICPAGESPASSWORD = "STATICPAGESPASSWORD";
            this.STATICPAGESSCHEMA = "STATICPAGESSCHEMA";
            this.STATICPAGESSERVER = "STATICPAGESSERVER";
            this.STATICPAGESPORT = "STATICPAGESPORT";
        }
    

        public static InitializerData getInstance()
        {
        return InitializerData.instance;
        }
    

        public virtual String getJdbcDriverSolutionInfo()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>");
        stringBuffer.append_("1. A JDBC driver you specified is not in your classpath.<br/>");
        stringBuffer.append_("Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>");
        stringBuffer.append_("Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>");
        stringBuffer.append_("Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>");
        stringBuffer.append_("2. The JDBC driver you specified does not exit.<br/>");
        stringBuffer.append_("Solution: Get a JDBC driver. <br/>");
        stringBuffer.append_("3. The JDBC driver you specified is not valid.<br/>");
        stringBuffer.append_("Solution: Use a valid JDBC driver.<p/>");
        return JR.toString(stringBuffer);
        }
    }
}

