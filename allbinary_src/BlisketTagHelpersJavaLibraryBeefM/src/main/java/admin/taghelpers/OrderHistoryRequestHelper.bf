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

    public class OrderHistoryRequestHelper : TagHelper
    {
        public LogUtil logUtil;
        public AbeClientInformationInterface abeClientInformation;
        public HttpServletRequest request;
        public String id;
        public String groupId;
        public String status;

        public void jfields_OrderHistoryRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_OrderHistoryRequestHelper();
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        this.getFormData();
        }
    

        public void getFormData()
        {
        this.id = this.request.getParameter(OrderData.ID);
        this.groupId = this.request.getParameter(ShippingMethodData.GROUP);
        this.status = this.request.getParameter(OrderHistoryData.STATUS);
        }
    

        public virtual String setOrderStatus()
        {
        {
            if (JString.compareTo(this.groupId, CommonPhoneStrings.getInstance().ZERO) != 0)
            {
                if (OrderItemsEntityFactory.getInstance().isEverythingShipped(this.id))
                {
                    this.status = OrderHistoryData.SHIPPED;
                }
                else
                {
                    this.status = OrderHistoryData.PARTIALLYSHIPPED;
                }
            }
            String success = JR.cat("Status successfully set to: ", JR.str(this.status));
            OrderHistoryEntityFactory.getInstance().setStatus(this.id, this.status);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF("Success", this, "setOrderStatus()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to set order status";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setOrderStatus()", e);
            }
            return error;
        }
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
            OrderHistoryEntityFactory.getInstance().setStatus(this.id, newStatus);
            OrderHistory orderHistory = OrderHistoryEntityFactory.getInstance().getOrder(this.id);
            new OrderStatusEmail(this.abeClientInformation, orderHistory).process();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF("Success", this, "setOrderStatus()");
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

