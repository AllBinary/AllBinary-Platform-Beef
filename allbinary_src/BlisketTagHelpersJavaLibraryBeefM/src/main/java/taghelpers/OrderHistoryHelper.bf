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

    public class OrderHistoryHelper : TagHelper
    {
        public LogUtil logUtil;
        public WeblisketSession weblisketSession;
        public StoreFrontInterface storeFrontInterface;
        public HashMap propertiesHashMap;
        public PageContext pageContext;
        public HttpServletRequest request;
        public StreetAddress streetAddress;
        public String id;
        public String groupId;
        public String status;
        public String newStatus;

        public void jfields_OrderHistoryHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap propertiesHashMap, PageContext pageContext)
        {
            this.jfields_OrderHistoryHelper();
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        String storeName = ((String)(Object)(propertiesHashMap.get(StoreFrontData.getInstance().NAME)));
        this.newStatus = ((String)(Object)(propertiesHashMap.get(OrderHistoryData.STATUS)));
        if (storeName != null)
        {
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName);
        }
        this.getFormData();
        }
    

        public void getFormData()
        {
        this.id = this.request.getParameter(OrderData.ID);
        this.groupId = this.request.getParameter(ShippingMethodData.GROUP);
        if (this.newStatus == null)
        {
            this.newStatus = this.request.getParameter(OrderHistoryData.STATUS);
        }
        }
    

        public virtual String setOrderStatus()
        {
        {
            String success = JR.cat("Status successfully set to: ", JR.str(this.status));
            OrderHistoryInterface orderReviewInterface = OrderHistoryFactory.getInstance(this.id);
            String status = orderReviewInterface.getStatus();
            if (JString.compareTo(status, OrderHistoryData.CANCELLED) == 0)
            {
                return JR.cat(JR.cat("Order ", JR.str(this.id)), " Already Cancelled<br/>");
            }
            else if (JString.compareTo(status, OrderHistoryData.SHIPPED) == 0)
            {
                return JR.cat(JR.cat("Order ", JR.str(this.id)), " Already Shipped. You can't cancel a shipped order.<br/>");
            }
            else if (JString.compareTo(status, OrderHistoryData.PREPROCESSING) == 0)
            {
                return JR.cat(JR.cat("Order ", JR.str(this.id)), " has been cancelled.<br/>");
            }
            else if (JString.compareTo(status, OrderHistoryData.PARTIALLYSHIPPED) == 0)
            {
                return JR.cat(JR.cat("Order ", JR.str(this.id)), " Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>");
            }
            else if (JString.compareTo(status, OrderHistoryData.PROCESSING) == 0)
            {
                OrderHistoryEntityInterface orderHistoryEntityInterface = OrderHistoryEntityFactory.getInstance();
                orderHistoryEntityInterface.setStatus(this.id, this.newStatus);
                return JR.cat(JR.cat("Order ", JR.str(this.id)), " has been cancelled.<br/>");
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "setOrderStatus()");
            }
            return "Error Setting Order Status";
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to set order status";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setOrderStatus()", e);
            }
            return JR.cat(JR.cat(JR.cat(JR.cat(JR.str(error), "<br/>"), "Exception: "), JR.str(e)), "<br/>");
        }
        }
    }
}

