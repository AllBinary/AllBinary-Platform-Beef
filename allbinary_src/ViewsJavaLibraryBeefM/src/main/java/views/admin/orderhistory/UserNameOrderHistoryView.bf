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

    public class UserNameOrderHistoryView : HttpStoreComponentView, ValidationComponentInterface, DomNodeInterface
    {
        public LogUtil logUtil;
        public HttpServletRequest request;
        public String userName;
        public String shipped;
        public String partiallyShipped;
        public String processing;
        public String preprocessing;
        public String cancelled;
        public String ON;

        public void jfields_UserNameOrderHistoryView()
        {
            this.logUtil = LogUtil.getInstance();
            this.ON = "on";
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_UserNameOrderHistoryView();
        
        this.request = ((HttpServletRequest)(Object)(this.getPageContext().getRequest()));
        this.userName = this.request.getParameter(UserData.USERNAME);
        this.preprocessing = this.request.getParameter(OrderHistoryData.PREPROCESSINGNAME);
        this.shipped = this.request.getParameter(OrderHistoryData.SHIPPEDNAME);
        this.partiallyShipped = this.request.getParameter(OrderHistoryData.PARTIALLYSHIPPEDNAME);
        this.processing = this.request.getParameter(OrderHistoryData.PROCESSINGNAME);
        this.cancelled = this.request.getParameter(OrderHistoryData.CANCELLEDNAME);
        }
    

        public virtual void addDomNodeInterfaces()
        {
        this.addDomNodeInterface(((DomNodeInterface)(Object)(this)));
        }
    

        public override String view()
        {
        {
            this.addDomNodeInterfaces();
            return base.view();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            Node node = document.createElement(OrderData.ORDERS);
            OrderHistoryEntity orderHistoryEntity = new OrderHistoryEntity();
            BasicArrayList orderReviewVector = orderHistoryEntity.getOrders(this.userName);
            int32 size = orderReviewVector.size();
            for (int32 index = 0; index < size; index++)
            {
                OrderHistory orderHistory = ((OrderHistory)(Object)(orderReviewVector.get(index)));
                Node orderHistoryNode = orderHistory.toXmlNode(document);
                Node orderNode = document.createElement(orderHistory.getPaymentMethod());
                node.appendChild(orderHistory.toXmlNode(document));
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF("Attempt to View a users order history", this, "view");
            }
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.PREPROCESSINGNAME, OrderHistoryData.PREPROCESSING));
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.PROCESSINGNAME, OrderHistoryData.PROCESSING));
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.CANCELLEDNAME, OrderHistoryData.CANCELLED));
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.PARTIALLYSHIPPEDNAME, OrderHistoryData.PARTIALLYSHIPPED));
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.SHIPPEDNAME, OrderHistoryData.SHIPPED));
            node.appendChild(ModDomHelper.createNameValueNodes(document, GLOBALS2.VIEWNAME, GLOBALS2.VIEW));
            return node;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            return null;
        }
        }
    

        public virtual Object isValid()
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF("Started", this, this.commonStrings.IS_VALID);
        }
        if (JR.same(UserName.getInstance().isValid(this.userName), true))
        {
            return true;
        }
        return false;
        }
    

        public virtual Document toValidationInfoDoc()
        {
        return null;
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public virtual String validationInfo()
        {
        if (this.userName == null)
        {
            return "No User Name Specified<br />";
        }
        if (JR.same(UserName.getInstance().isValid(this.userName), false))
        {
            return "Invalid User Name<br />";
        }
        return "Unknown Error<br />";
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

