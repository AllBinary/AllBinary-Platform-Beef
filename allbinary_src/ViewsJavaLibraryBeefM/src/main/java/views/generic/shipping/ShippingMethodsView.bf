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

    public class ShippingMethodsView : HttpStoreComponentView, DomNodeInterface
    {
        public LogUtil logUtil;
        public ShippingMethods shippingMethods;
        public StoreFrontInterface storeFrontInterface;

        public void jfields_ShippingMethodsView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_ShippingMethodsView();
        
        this.storeFrontInterface = StoreFrontFactory.getInstance(this.getTransformInfoInterface().getStoreName());
        this.shippingMethods = new ShippingMethods(this.abeClientInformation, this.storeFrontInterface);
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            Node shippingMethodsNode = document.createElement(ShippingMethodsData.SHIPPINGMETHODSORDERSUMMARIES);
            OrderInterface order = this.getWeblisketSession().getOrder();
            BasketInterface basket = this.getWeblisketSession().getOrder().getBasket();
            StreetAddressesEntityInterface shippingAddressesEntityInterface = ShippingAddressesEntityFactory.getInstance().getInstance(this.getWeblisketSession().getUserName());
            StreetAddress streetAddress = shippingAddressesEntityInterface.getDefault();
            BasicArrayList shippingVector = this.shippingMethods.get();
            int32 size = shippingVector.size();
            for (int32 index = 0; index < size; index++)
            {
                Node shippingMethodNode = document.createElement(ShippingMethodsData.SHIPPINGMETHODORDERSUMMARY);
                ShippingInterface shipping = ((ShippingInterface)(Object)(shippingVector.get(index)));
                DomNodeInterface shippingView = ((DomNodeInterface)(Object)(shipping));
                shippingMethodNode.appendChild(shippingView.toXmlNode(document));
                Money shippingCost = shipping.getCost(order);
                Money subTotal = basket.getSubTotal();
                Object taxRate = TaxFactory.getInstance().getInstance(this.abeClientInformation, this.storeFrontInterface).getTaxRate(streetAddress, this.storeFrontInterface);
                Money tax = new Money();
                Money total = new Money();
                total.add(JR.toString(shippingCost));
                total.add(JR.toString(subTotal));
                tax.add(JR.toString(total));
                tax.multiply(taxRate);
                total.add(JR.toString(tax));
                shippingMethodNode.appendChild(ModDomHelper.createNameValueNodes(document, ShippingMethodsData.SHIPPINGCOST, JR.toString(shippingCost)));
                shippingMethodNode.appendChild(ModDomHelper.createNameValueNodes(document, ShippingMethodsData.TAXRATE, JR.toString(taxRate)));
                shippingMethodNode.appendChild(ModDomHelper.createNameValueNodes(document, ShippingMethodsData.SUBTOTAL, JR.toString(subTotal)));
                shippingMethodNode.appendChild(ModDomHelper.createNameValueNodes(document, ShippingMethodsData.TAX, JR.toString(tax)));
                shippingMethodNode.appendChild(ModDomHelper.createNameValueNodes(document, ShippingMethodsData.TOTAL, JR.toString(total)));
                shippingMethodNode.appendChild(ModDomHelper.createNameValueNodes(document, EntryData.getInstance().DEFAULT, this.shippingMethods.getDefault().getName()));
                shippingMethodsNode.appendChild(shippingMethodNode);
            }
            return shippingMethodsNode;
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
            String error = "Failed to view ShippingMethods";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            return error;
        }
        }
    }
}

