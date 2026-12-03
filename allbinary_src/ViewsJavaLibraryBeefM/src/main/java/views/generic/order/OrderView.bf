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

    public class OrderView : HttpStoreComponentView, DomNodeInterface
    {
        public LogUtil logUtil;
        public HttpServletRequest request;
        public Order order;
        public OrderHistory orderHistory;
        public BasketReview basketReview;

        public void jfields_OrderView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_OrderView();
        
        this.request = ((HttpServletRequest)(Object)(this.getPageContext().getRequest()));
        this.getFormData();
        }
    

        public void getFormData()
        {
        String id = this.request.getParameter(OrderData.ID);
        if (id == null)
        {
            id = this.getWeblisketSession().getOrder().getId();
        }
        this.order = new Order(new Basket());
        this.order.setId(id);
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            Node orderHistoryNode = this.orderHistory.toXmlNode(document);
            Node node = document.createElement(this.orderHistory.getPaymentMethod());
            orderHistoryNode.appendChild(this.basketReview.toXmlNode(document));
            node.appendChild(orderHistoryNode);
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
    }
}

