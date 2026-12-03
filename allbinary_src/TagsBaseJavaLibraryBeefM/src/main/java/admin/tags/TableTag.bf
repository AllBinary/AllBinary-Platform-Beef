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

    public class TableTag : PropertiesTag
    {
        public LogUtil logUtil;
        public String enabled;
        public TagHelperFactoryInterface tagHelperFactoryInterface;
        public TagHelperFactoryInterface tagRequestHelperFactoryInterface;
        public Object requestObject;
        public Object current;
        public Object total;

        public void jfields_TableTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_TableTag();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public virtual void setIsSelected(String enabled)
        {
        this.enabled = enabled;
        }
    

        public virtual bool isEnabled()
        {
        if (!(StringValidationUtil.getInstance().isEmpty(this.enabled)))
        {
            if (BooleanUtil.getInstance().getFromString(this.enabled) || (JString.compareTo(this.enabled, "on") == 0))
            {
                return true;
            }
        }
        return false;
        }
    

        public virtual void setTagHelperFactory(TagHelperFactoryInterface tagHelperFactoryInterface)
        {
        this.tagHelperFactoryInterface = tagHelperFactoryInterface;
        }
    

        public virtual TagHelperFactoryInterface getTagHelperFactoryInterface()
        {
        return this.tagHelperFactoryInterface;
        }
    

        public virtual void setTagRequestHelperFactory(TagHelperFactoryInterface tagHelperFactoryInterface)
        {
        this.tagRequestHelperFactoryInterface = tagHelperFactoryInterface;
        }
    

        public virtual TagHelperFactoryInterface getTagRequestHelperFactoryInterface()
        {
        return this.tagRequestHelperFactoryInterface;
        }
    

        public virtual void setCurrent(Object current)
        {
        this.current = current;
        }
    

        public virtual Object getCurrent()
        {
        return this.current;
        }
    

        public virtual void setTotal(Object total)
        {
        this.total = total;
        }
    

        public virtual Object getTotal()
        {
        return this.total;
        }
    

        public virtual String drop()
        {
        {
            Object anyType = this.getTagHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("drop", null);
            String result = ((String)(Object)(method.invoke(anyType, null)));
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to drop table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error;
        }
        }
    

        public virtual String create()
        {
        {
            Object anyType = this.getTagHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("create", null);
            String result = ((String)(Object)(method.invoke(anyType, null)));
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to create table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e);
            }
            return error;
        }
        }
    

        public virtual String restore()
        {
        {
            Object anyType = this.getTagHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("restore", null);
            String result = ((String)(Object)(method.invoke(anyType, null)));
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to restore backup";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e);
            }
            return error;
        }
        }
    

        public virtual String backup()
        {
        {
            Object anyType = this.getTagHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("backup", null);
            String result = ((String)(Object)(method.invoke(anyType, null)));
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to make backup";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e);
            }
            return error;
        }
        }
    

        public virtual String insert()
        {
        {
            String helperClass = JR.getClass(this.requestObject);
            Method method = helperClass.getMethod("insert", null);
            String result = ((String)(Object)(method.invoke(this.requestObject, null)));
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to insert";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insert()", e);
            }
            return error;
        }
        }
    

        public virtual String delete_()
        {
        {
            String helperClass = JR.getClass(this.requestObject);
            Method method = helperClass.getMethod(this.commonStrings.delete_, null);
            String result = ((String)(Object)(method.invoke(this.requestObject, null)));
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to delete";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e);
            }
            return error;
        }
        }
    

        public virtual String update()
        {
        {
            String helperClass = JR.getClass(this.requestObject);
            Method method = helperClass.getMethod("update", null);
            String result = ((String)(Object)(method.invoke(this.requestObject, null)));
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to update";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error;
        }
        }
    

        public virtual int32 doStartTag()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
            {
                HttpServletRequest request = ((HttpServletRequest)(Object)(this.pageContext.getRequest()));
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("TableTag Helper: ");
                stringBuffer.append_(JR.getClass(this.getTagHelperFactoryInterface()));
                stringBuffer.append_(" Request URI: ");
                stringBuffer.append_(request.getRequestURI());
                this.logUtil.putF(JR.toString(stringBuffer), this, this.tagStrings.DO_START_TAG);
            }
            if (this.getTagRequestHelperFactoryInterface() != null)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                {
                    this.logUtil.putF(JR.cat("TableTag RequestHelper: ", JR.str(JR.getClass(this.getTagRequestHelperFactoryInterface()))), this, this.tagStrings.DO_START_TAG);
                }
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
                {
                    this.logUtil.putF("TableTag RequestHelper: null", this, this.tagStrings.DO_START_TAG);
                }
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
            {
                this.logUtil.putF(JR.cat("TableTag this.getCommand(): ", JR.str(this.getCommand())), this, this.tagStrings.DO_START_TAG);
            }
            if (this.isEnabled())
            {
                if (this.getCommand() != null)
                {
                    if (((((JString.compareTo(this.getCommand(), this.commonStrings.INSERT) == 0) || (JString.compareTo(this.getCommand(), SqlStrings.getInstance().INSERT_INTO) == 0)) || (JString.compareTo(this.getCommand(), this.commonStrings.DELETE) == 0)) || (JString.compareTo(this.getCommand(), this.commonStrings.UPDATE) == 0)) || (JString.compareTo(this.getCommand(), SqlStrings.getInstance().UPDATE) == 0))
                    {
                        this.requestObject = this.getTagRequestHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext);
                    }
                    if ((JString.compareTo(this.getCommand(), this.commonStrings.INSERT) == 0) || (JString.compareTo(this.getCommand(), SqlStrings.getInstance().INSERT_INTO) == 0))
                    {
                        this.insert();
                    }
                    else if (JString.compareTo(this.getCommand(), this.commonStrings.DELETE) == 0)
                    {
                        this.delete_();
                    }
                    else if ((JString.compareTo(this.getCommand(), this.commonStrings.UPDATE) == 0) || (JString.compareTo(this.getCommand(), SqlStrings.getInstance().UPDATE) == 0))
                    {
                        this.update();
                    }
                    if (JString.compareTo(this.getCommand(), GLOBALS2.BACKUP) == 0)
                    {
                        String output = this.backup();
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT))
                        {
                            this.pageContext.getOut().print(JR.cat(JR.str(output), "<br />"));
                        }
                        return TableTag.SKIP_BODY;
                    }
                    else if (JString.compareTo(this.getCommand(), GLOBALS2.RESTORE) == 0)
                    {
                        this.getPropertiesHashMap().put("current", this.getCurrent());
                        this.getPropertiesHashMap().put("total", this.getTotal());
                        String output = this.restore();
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT))
                        {
                            this.pageContext.getOut().print(JR.cat(JR.str(output), "<br />"));
                        }
                        return TableTag.SKIP_BODY;
                    }
                    else if (JString.compareTo(this.getCommand(), this.commonStrings.DROP) == 0)
                    {
                        String output = this.drop();
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT))
                        {
                            this.pageContext.getOut().print(JR.cat(JR.str(output), "<br />"));
                        }
                        return TableTag.SKIP_BODY;
                    }
                    else if (JString.compareTo(this.getCommand(), this.commonStrings.CREATE) == 0)
                    {
                        String output = this.create();
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT))
                        {
                            this.pageContext.getOut().print(JR.cat(JR.str(output), "<br />"));
                        }
                        return TableTag.SKIP_BODY;
                    }
                    else if (JString.compareTo(this.getCommand(), this.commonStrings.INSERT) == 0)
                    {
                        String output = this.insert();
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT))
                        {
                            this.pageContext.getOut().print(JR.cat(JR.str(output), "<br />"));
                        }
                    }
                    else if (JString.compareTo(this.getCommand(), this.commonStrings.DELETE) == 0)
                    {
                        String output = this.delete_();
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT))
                        {
                            this.pageContext.getOut().print(JR.cat(JR.str(output), "<br />"));
                        }
                    }
                    else if (JString.compareTo(this.getCommand(), this.commonStrings.UPDATE) == 0)
                    {
                        String output = this.update();
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT))
                        {
                            this.pageContext.getOut().print(JR.cat(JR.str(output), "<br />"));
                        }
                    }
                }
            }
            return TableTag.EVAL_BODY_INCLUDE;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return TableTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return TableTag.SKIP_BODY;
        }
        }
    }
}

