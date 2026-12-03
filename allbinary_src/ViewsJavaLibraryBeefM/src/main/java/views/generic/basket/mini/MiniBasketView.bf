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

    public class MiniBasketView : HttpStoreComponentView, DomNodeInterface
    {
        public LogUtil logUtil;

        public void jfields_MiniBasketView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_MiniBasketView();
        
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            BasketInterface basketInterface = this.getWeblisketSession().getOrder().getBasket();
            Node basketNode = document.createElement(BasketData.BASKET);
            Node totalNumberNode = document.createElement(SearchData.TOTAL_NUMBER_ITEMS);
            Node totalNumberTextNode = document.createTextNode(JR.toString(basketInterface.getNumberOfItems()));
            totalNumberNode.appendChild(totalNumberTextNode);
            Node totalWeightNode = document.createElement(BasketData.TOTALWEIGHT);
            Node totalWeightTextNode = document.createTextNode(JString.toString(basketInterface.getTotalWeight()));
            totalWeightNode.appendChild(totalWeightTextNode);
            Node subTotalNode = document.createElement(BasketData.SUBTOTAL);
            Node subTotalTextNode = document.createTextNode(JR.toString(basketInterface.getSubTotal()));
            subTotalNode.appendChild(subTotalTextNode);
            basketNode.appendChild(totalNumberNode);
            basketNode.appendChild(totalWeightNode);
            basketNode.appendChild(subTotalNode);
            return basketNode;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            { JR.Throw(e); return default; }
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

