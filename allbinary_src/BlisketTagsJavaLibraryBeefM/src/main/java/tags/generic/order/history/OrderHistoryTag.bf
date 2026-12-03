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

    public class OrderHistoryTag : StoreValidationTransformTag
    {
        public LogUtil logUtil;
        public String status;

        public void jfields_OrderHistoryTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_OrderHistoryTag();
        }
    

        public virtual void setStatus(String value)
        {
        this.status = value;
        }
    

        public String setOrderStatus()
        {
        {
            Object anyType = OrderHistoryHelperFactory.getInstance(this.getPropertiesHashMap(), this.pageContext);
            String helperClass = JR.getClass(anyType);
            Method method = helperClass.getMethod("setOrderStatus", null);
            String result = ((String)(Object)(method.invoke(anyType, null)));
            return result;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to view order table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setOrderStatus()", e);
            }
            return error;
        }
        }
    

        public override int32 doStartTag()
        {
        {
            this.setName("Basic Order History View");
            this.setObjectFile("views.generic.order.history.ValidationView");
            if (this.getCommand() != null)
            {
                if (JString.compareTo(this.getCommand(), OrderHistoryData.SETSTATUS) == 0)
                {
                    this.getPropertiesHashMap().put(OrderHistoryData.STATUS, this.status);
                    this.pageContext.getOut().print(this.setOrderStatus());
                }
                else if (JString.compareTo(this.getCommand(), GLOBALS2.VIEW) == 0)
                {
                }
                else
                {
                    { JR.Throw(new JException(JR.cat("No Such View Command: ", JR.str(this.getCommand())))); return default; }
                }
                return base.doStartTag();
            }
            { JR.Throw(new JException("Command Null")); return default; }
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return OrderHistoryTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return OrderHistoryTag.SKIP_BODY;
        }
        }
    }
}

