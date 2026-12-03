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

    public class OrderItemsRequestHelper : TagHelper
    {
        public LogUtil logUtil;
        public HttpServletRequest request;
        public String id;
        public String groupId;
        public String status;

        public void jfields_OrderItemsRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_OrderItemsRequestHelper();
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        this.getFormData();
        }
    

        public void getFormData()
        {
        this.id = this.request.getParameter(OrderData.ID);
        this.groupId = this.request.getParameter(ShippingMethodData.GROUP);
        this.status = this.request.getParameter(OrderHistoryData.STATUS);
        }
    

        public virtual String setOrderStatus(String newStatus)
        {
            var newStatus = newStatus;
        {
            if (newStatus == null)
            {
                newStatus = this.status;
            }
            String success = JR.cat("Status successfully set to: ", JR.str(newStatus));
            OrderItemsEntityFactory.getInstance().setStatus(this.id, this.groupId, newStatus);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "setOrderStatus(newStatus)");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to view order table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setOrderStatus(newStatus)", e);
            }
            return error;
        }
        }
    

        public virtual String setOrderStatus()
        {
        {
            String success = JR.cat("Status successfully set to: ", JR.str(this.status));
            OrderItemsEntityFactory.getInstance().setStatus(this.id, this.groupId, this.status);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "setOrderStatus(newStatus)");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to view order table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setOrderStatus(newStatus)", e);
            }
            return error;
        }
        }
    }
}

