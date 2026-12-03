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

    public class BasketView : HttpStoreComponentView, DomNodeInterface
    {
        public LogUtil logUtil;
        public HttpServletRequest request;

        public void jfields_BasketView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_BasketView();
        
        this.request = ((HttpServletRequest)(Object)(this.getPageContext().getRequest()));
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            InventoryEntity inventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance();
            BasketInterface basketInterface = this.getWeblisketSession().getOrder().getBasket();
            Node basketNode = document.createElement(BasketData.BASKET);
            HashMap itemsAndNumberInBasket = basketInterface.getItems();
            int32 numberOfResults = 1;
            Set items = itemsAndNumberInBasket.keySet();
            Object[] productArray = items.toArray();
            int32 size = ((int32)productArray.Count);
            for (int32 index = 0; index < size; index++)
            {
                String product = JString.newString(((String)(Object)(productArray[index])));
                ItemInterface itemInterface = inventoryEntity.getItem(product);
                if (itemInterface != null)
                {
                    BasicItemView basicItemView = new BasicItemView(itemInterface, new BasicArrayListD());
                    Node node = basicItemView.toXmlNode(document);
                    String numberInBasket = JR.toString(basketInterface.getNumberOf(product));
                    node.appendChild(ModDomHelper.createNameValueNodes(document, BasketData.ITEMTOTALINBASKET, numberInBasket));
                    Money itemPrice = itemInterface.getPrice();
                    Money itemTotal = new Money(itemPrice);
                    itemTotal.multiply(basketInterface.getNumberOf(product).intValue());
                    node.appendChild(ModDomHelper.createNameValueNodes(document, BasketData.ITEMTOTAL, JR.toString(itemTotal)));
                    basketNode.appendChild(node);
                }
                else
                {
                    this.logUtil.putF(JR.cat("Product Failed: ", JR.str(product)), this, "toXmlNode");
                }
                numberOfResults++;
            }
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

