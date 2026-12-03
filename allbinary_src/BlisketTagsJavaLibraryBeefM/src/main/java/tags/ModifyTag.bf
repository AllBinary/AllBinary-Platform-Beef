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

    public class ModifyTag : HelperTag
    {
        public LogUtil logUtil;

        public void jfields_ModifyTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TagHelperFactoryInterface tagHelperFactoryInterface) : base(tagHelperFactoryInterface)
        {
            this.jfields_ModifyTag();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public virtual String insert()
        {
        {
            String helperClass = JR.getClass(this.getHelper());
            Method method = helperClass.getMethod("insert", null);
            String result = ((String)(Object)(method.invoke(this.getHelper(), null)));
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
            String helperClass = JR.getClass(this.getHelper());
            Method method = helperClass.getMethod(this.commonStrings.delete_, null);
            String result = ((String)(Object)(method.invoke(this.getHelper(), null)));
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
            String helperClass = JR.getClass(this.getHelper());
            Method method = helperClass.getMethod("update", null);
            String result = ((String)(Object)(method.invoke(this.getHelper(), null)));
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
                stringBuffer.append_("Command: ");
                stringBuffer.append_(this.getCommand());
                stringBuffer.append_(" Request URI: ");
                stringBuffer.append_(request.getRequestURI());
                this.logUtil.putF(JR.toString(stringBuffer), this, this.tagStrings.DO_START_TAG);
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
            {
            }
            if (this.getCommand() != null)
            {
                this.setHelper();
                CommonStrings commonStrings = CommonStrings.getInstance();
                if (JString.compareTo(this.getCommand(), commonStrings.INSERT) == 0)
                {
                    String output = this.insert();
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT))
                    {
                        this.pageContext.getOut().print(JR.cat(JR.str(output), "<br />"));
                    }
                }
                else if (JString.compareTo(this.getCommand(), commonStrings.DELETE) == 0)
                {
                    String output = this.delete_();
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT))
                    {
                        this.pageContext.getOut().print(JR.cat(JR.str(output), "<br />"));
                    }
                }
                else if (JString.compareTo(this.getCommand(), commonStrings.UPDATE) == 0)
                {
                    String output = this.update();
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT))
                    {
                        this.pageContext.getOut().print(JR.cat(JR.str(output), "<br />"));
                    }
                }
            }
            return this.EVAL_BODY_INCLUDE;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return ModifyTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return ModifyTag.SKIP_BODY;
        }
        }
    }
}

