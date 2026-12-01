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

    public class BasicViewData
    {
        public String GENERICDIR;
        public String USERDIR;
        public String ADDRESSDIR;
        public String BILLINGADDRESSDIR;
        public String SHIPPINGADDRESSDIR;
        public String COMMERCEDIR;
        public String INVENTORYDIR;
        public String BASKETDIR;
        public String ITEMDIR;
        public String MONEYDIR;
        public String SHIPPINGDIR;
        public String ORDERDIR;
        public String ORDEREMAILDIR;
        public String ORDERHISTORYDIR;
        public String ORDERREVIEWDIR;
        public String PAYMENTDIR;
        public String GENERATIONDIR;
        public String PRODUCTSDIR;
        public String IGNOREXMLXSL;
        public String REVIEWORDERVIEWXSL;
        public String ORDERVIEWXSL;
        public String INVENTORYXSL;
        public String BASKETXSL;
        public String CHECKOUTBASKETXSL;
        public String MINIBASKETXSL;
        public String BILLINGADDRESSCHANGEFORMXSL;
        public String BILLINGADDRESSINPUTFORMXSL;
        public String BILLINGADDRESSVIEWXSL;
        public String SHIPPINGADDRESSCHANGEFORMXSL;
        public String SHIPPINGADDRESSINPUTFORMXSL;
        public String SHIPPINGADDRESSVIEWXSL;
        public String NEWTAXADDRESSXSL;
        public String EDITTAXADDRESSXSL;
        public String SHIPPINGMETHODSXSL;
        public String ORDERCUSTOMEREMAILVIEWXSL;
        public String ORDERMANAGEREMAILVIEWXSL;
        public String EDITCUSTOMERXSL;
        public String ORDERHISTORYXSL;
        public String PAYMENTVIEWXSL;
        public String SUMMARYXSL;
        public String PAYMENTGATEWAYOPTIONSXSL;
        public String MAKEPAYMENTVIEWXSL;
        public static BasicViewData instance;

        static this()
        {
            BasicViewData.instance = new BasicViewData();
        }

        public void jfields_BasicViewData()
        {
            this.GENERICDIR = "generic/";
            this.USERDIR = JR.cat(JR.str(this.GENERICDIR), "user/");
            this.ADDRESSDIR = JR.cat(JR.str(this.USERDIR), "address/");
            this.BILLINGADDRESSDIR = JR.cat(JR.str(this.ADDRESSDIR), "billing/");
            this.SHIPPINGADDRESSDIR = JR.cat(JR.str(this.ADDRESSDIR), "shipping/");
            this.COMMERCEDIR = JR.cat(JR.str(this.USERDIR), "commerce/");
            this.INVENTORYDIR = JR.cat(JR.str(this.COMMERCEDIR), "inventory/");
            this.BASKETDIR = JR.cat(JR.str(this.INVENTORYDIR), "basket/");
            this.ITEMDIR = JR.cat(JR.str(this.INVENTORYDIR), "item/");
            this.MONEYDIR = JR.cat(JR.str(this.COMMERCEDIR), "money/");
            this.SHIPPINGDIR = JR.cat(JR.str(this.COMMERCEDIR), "shipping/");
            this.ORDERDIR = JR.cat(JR.str(this.INVENTORYDIR), "order/");
            this.ORDEREMAILDIR = JR.cat(JR.str(this.ORDERDIR), "email/");
            this.ORDERHISTORYDIR = JR.cat(JR.str(this.ORDERDIR), "history/");
            this.ORDERREVIEWDIR = JR.cat(JR.str(this.ORDERDIR), "review/");
            this.PAYMENTDIR = JR.cat(JR.str(this.MONEYDIR), "payment/");
            this.GENERATIONDIR = JR.cat(JR.str(this.GENERICDIR), "generation/");
            this.PRODUCTSDIR = JR.cat(JR.str(this.GENERICDIR), "products/");
            this.IGNOREXMLXSL = JR.cat(JR.str(this.GENERICDIR), "ignoreXmlView.xsl");
            this.REVIEWORDERVIEWXSL = JR.cat(JR.str(this.ORDERREVIEWDIR), "reviewOrderView.xsl");
            this.ORDERVIEWXSL = this.REVIEWORDERVIEWXSL;
            this.INVENTORYXSL = JR.cat(JR.str(this.INVENTORYDIR), "inventory.xsl");
            this.BASKETXSL = JR.cat(JR.str(this.BASKETDIR), "basket.xsl");
            this.CHECKOUTBASKETXSL = JR.cat(JR.str(this.BASKETDIR), "staticBasket.xsl");
            this.MINIBASKETXSL = JR.cat(JR.str(this.BASKETDIR), "miniBasket.xsl");
            this.BILLINGADDRESSCHANGEFORMXSL = JR.cat(JR.str(this.BILLINGADDRESSDIR), "billingAddressChangeForm.xsl");
            this.BILLINGADDRESSINPUTFORMXSL = JR.cat(JR.str(this.BILLINGADDRESSDIR), "billingAddressInputForm.xsl");
            this.BILLINGADDRESSVIEWXSL = JR.cat(JR.str(this.BILLINGADDRESSDIR), "billingAddressView.xsl");
            this.SHIPPINGADDRESSCHANGEFORMXSL = JR.cat(JR.str(this.SHIPPINGADDRESSDIR), "shippingAddressChangeForm.xsl");
            this.SHIPPINGADDRESSINPUTFORMXSL = JR.cat(JR.str(this.SHIPPINGADDRESSDIR), "shippingAddressInputForm.xsl");
            this.SHIPPINGADDRESSVIEWXSL = JR.cat(JR.str(this.SHIPPINGADDRESSDIR), "shippingAddressView.xsl");
            this.NEWTAXADDRESSXSL = JR.cat(JR.str(this.SHIPPINGADDRESSDIR), "newTaxAddressView.xsl");
            this.EDITTAXADDRESSXSL = JR.cat(JR.str(this.SHIPPINGADDRESSDIR), "editTaxAddressView.xsl");
            this.SHIPPINGMETHODSXSL = JR.cat(JR.str(this.SHIPPINGDIR), "shippingMethods.xsl");
            this.ORDERCUSTOMEREMAILVIEWXSL = JR.cat(JR.str(this.ORDEREMAILDIR), "orderCustomerEmailView.xsl");
            this.ORDERMANAGEREMAILVIEWXSL = JR.cat(JR.str(this.ORDEREMAILDIR), "orderManagerEmailView.xsl");
            this.EDITCUSTOMERXSL = JR.cat(JR.str(this.USERDIR), "editCustomerInputForm.xsl");
            this.ORDERHISTORYXSL = JR.cat(JR.str(this.ORDERHISTORYDIR), "orderHistory.xsl");
            this.PAYMENTVIEWXSL = JR.cat(JR.str(this.PAYMENTDIR), "paymentView.xsl");
            this.SUMMARYXSL = JR.cat(JR.str(this.ITEMDIR), "summary/summary.xsl");
            this.PAYMENTGATEWAYOPTIONSXSL = JR.cat(JR.str(this.PAYMENTDIR), "paymentGatewayOptions.xsl");
            this.MAKEPAYMENTVIEWXSL = JR.cat(JR.cat(JR.str(this.PAYMENTDIR), "invoice/"), "makePayment.xsl");
        }
    

        public static BasicViewData getInstance()
        {
        return BasicViewData.instance;
        }
    

        public this()
        {
            this.jfields_BasicViewData();
        }
    }
}

