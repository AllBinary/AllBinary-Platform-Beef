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

    public class UserHelper : Table
    {
        public LogUtil logUtil;
        public HashMap hashMap;
        public PageContext pageContext;
        public HttpServletRequest request;
        public String path;
        public Portion portion;

        public void jfields_UserHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_UserHelper();
        this.hashMap = hashMap;
        this.pageContext = pageContext;
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        this.path = JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH));
        this.portion = new Portion(hashMap);
        }
    

        public override String delete_()
        {
        {
            HashMap requestHashMap = new RequestParams(this.request).toHashMap();
            UserName userName = new UserName(requestHashMap);
            UserEntityFactory.getInstance().deleteWhere(UserData.USERNAME, userName.get());
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Successfully Removed the user with ");
            stringBuffer.append_(UserData.USERNAME);
            stringBuffer.append_("=");
            stringBuffer.append_(userName.get());
            stringBuffer.append_(" from to the user table");
            String success = JR.toString(stringBuffer);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "delete()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = JR.cat(JR.cat("Failed to remove user with ", JR.str(UserData.USERNAME)), " from User table");
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e);
            }
            return error;
        }
        }
    

        public override String insert()
        {
        {
            UserInterface userInterface = NewUserFactory.getInstance(this.request, this.hashMap);
            String enable = ((String)(Object)(this.hashMap.get(EntryData.getInstance().ENABLE)));
            if (!(StringValidationUtil.getInstance().isEmpty(enable)))
            {
                userInterface.setEnable(enable);
            }
            BasicArrayList values = userInterface.toVector();
            UserEntityFactory.getInstance().insert(values);
            String success = "New User Successfully added to the Users Table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "add()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to add User";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "add()", e);
            }
            return error;
        }
        }
    

        public override String update()
        {
        {
            UserInterface user = NewUserFactory.getInstance(this.request, this.hashMap);
            HashMap values = user.toHashMap();
            UserEntityFactory.getInstance().update(user.getUserName(), values);
            String success = "New User Successfully added to the Users Table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "update()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to add User";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error;
        }
        }
    

        public override String drop()
        {
        {
            String success = UserEntityFactory.getInstance().dropTable();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
            {
                this.logUtil.putF(success, this, this.commonStrings.DROP);
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to drop user table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error;
        }
        }
    

        public override String create()
        {
        {
            String success = UserEntityFactory.getInstance().createTable();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
            {
                this.logUtil.putF(success, this, "create()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to create user table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e);
            }
            return error;
        }
        }
    

        public override String restore()
        {
        {
            String success = "Restore Successful";
            String result = AbSqlTableUtil.getInstance().restoreTable(UserEntityFactory.getInstance(), this.portion);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "restore()");
            }
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to restore backup";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e);
            }
            return error;
        }
        }
    

        public override String backup()
        {
        {
            String success = "Restore Successful";
            String result = AbSqlTableUtil.getInstance().backupTable(UserEntityFactory.getInstance());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
            {
                this.logUtil.putF(success, this, "backup()");
            }
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to make backup";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e);
            }
            return error;
        }
        }
    }
}

