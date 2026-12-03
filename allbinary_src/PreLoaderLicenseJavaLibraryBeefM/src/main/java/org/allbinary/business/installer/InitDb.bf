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

    public class InitDb
    {
        public Object anyType;
        public String METHOD_CALL_GET_HOST_NAME;
        public String METHOD_CALL_ADD_USERS;
        public String METHOD_CALL_ADD_DATABASES;
        public String METHOD_CALL_ADD_TABLES;
        public String METHOD_CALL_TEMP_MAIN_PATH;
        public String METHOD_CALL_MAIN_PATH;

        public void jfields_InitDb()
        {
            this.METHOD_CALL_GET_HOST_NAME = "getHostName";
            this.METHOD_CALL_ADD_USERS = "addUsers";
            this.METHOD_CALL_ADD_DATABASES = "addDatabases";
            this.METHOD_CALL_ADD_TABLES = "addTables";
            this.METHOD_CALL_TEMP_MAIN_PATH = "useTemporaryMainPath";
            this.METHOD_CALL_MAIN_PATH = "useNormalMainPath";
        }
    

        public this()
        {
            this.jfields_InitDb();
        }
    

        public this(DbConnectionInfo dbConnectionInfo)
        {
            this.jfields_InitDb();
        }
    

        public virtual void setHelper(Object anyType)
        {
        this.anyType = anyType;
        }
    

        public virtual Object getHelper()
        {
        return this.anyType;
        }
    

        public String getHostName()
        {
        {
            String dynamicClass = JR.getClass(this.anyType);
            Method method = dynamicClass.getMethod(this.METHOD_CALL_GET_HOST_NAME, null);
            String result = ((String)(Object)(method.invoke(this.anyType, null)));
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return null;
        }
        }
    

        public virtual bool addUsers()
        {
        {
            String dynamicClass = JR.getClass(this.anyType);
            Method method = dynamicClass.getMethod(this.METHOD_CALL_ADD_USERS, null);
            Object result = ((Object)(method.invoke(this.anyType, null)));
            return JR.booleanValue(result);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return false;
        }
        }
    

        public virtual bool addDatabases()
        {
        {
            String dynamicClass = JR.getClass(this.anyType);
            Method method = dynamicClass.getMethod(this.METHOD_CALL_ADD_DATABASES, null);
            Object result = ((Object)(method.invoke(this.anyType, null)));
            return JR.booleanValue(result);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return false;
        }
        }
    

        public virtual bool addTables()
        {
        {
            String dynamicClass = JR.getClass(this.anyType);
            Method method = dynamicClass.getMethod(this.METHOD_CALL_ADD_TABLES, null);
            Object result = ((Object)(method.invoke(this.anyType, null)));
            return JR.booleanValue(result);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return false;
        }
        }
    

        public virtual bool useTemporaryMainPath()
        {
        {
            String dynamicClass = JR.getClass(this.anyType);
            Method method = dynamicClass.getMethod(this.METHOD_CALL_TEMP_MAIN_PATH, null);
            Object result = ((Object)(method.invoke(this.anyType, null)));
            return JR.booleanValue(result);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return false;
        }
        }
    

        public virtual bool useNormalMainPath()
        {
        {
            String dynamicClass = JR.getClass(this.anyType);
            Method method = dynamicClass.getMethod(this.METHOD_CALL_MAIN_PATH, null);
            Object result = ((Object)(method.invoke(this.anyType, null)));
            return JR.booleanValue(result);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return false;
        }
        }
    }
}

