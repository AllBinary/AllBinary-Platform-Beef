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

    public class OrderHistoryTag : TableTag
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
        this.setTagHelperFactory(new OrderHistoryHelperFactory());
        this.setTagRequestHelperFactory(new OrderHistoryRequestHelperFactory());
        }
    

        public virtual void setStatus(String value)
        {
        this.status = value;
        }
    

        public String setOrderStatus()
        {
        {
            HttpServletRequest request = ((HttpServletRequest)(Object)(this.pageContext.getRequest()));
            Object anyType = new OrderHistoryRequestHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext);
            if (this.status == null)
            {
                String helperClass = JR.getClass(anyType);
                Method method = helperClass.getMethod("setOrderStatus", null);
                String result = ((String)(Object)(method.invoke(anyType, null)));
                return result;
            }
            else
            {
                String helperClass = JR.getClass(anyType);
                String[] methodParams = new String[] (JR.getClass(this.status));
                Method method = helperClass.getMethod("setOrderStatus", methodParams);
                Object[] methodArgs = new Object[] (this.status);
                String result = ((String)(Object)(method.invoke(anyType, methodArgs)));
                return result;
            }
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to set Order Status";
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
            if (this.isEnabled())
            {
                if (this.getCommand() != null)
                {
                    this.getPropertiesHashMap().put(OrderHistoryData.STATUS, this.status);
                    if (JString.compareTo(this.getCommand(), OrderHistoryData.SETSTATUS) == 0)
                    {
                        this.setOrderStatus();
                    }
                    else
                    {
                        return base.doStartTag();
                    }
                }
            }
            return OrderHistoryTag.SKIP_BODY;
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

