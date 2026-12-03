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

    public class AddTaxValidationView : ShippingAddressView, ValidationComponentInterface
    {
        public LogUtil logUtil;

        public void jfields_AddTaxValidationView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_AddTaxValidationView();
        
        }
    

        public virtual Object isValid()
        {
        {
            this.streetAddress = new StreetAddress(this.getRequest());
            StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(this.getTransformInfoInterface().getStoreName());
            TaxModuleInterface taxInterface = TaxFactory.getInstance().getInstance(this.abeClientInformation, storeFrontInterface);
            if (taxInterface == null)
            {
                return false;
            }
            if (JR.same(taxInterface.isValid(this.streetAddress, storeFrontInterface), false))
            {
                return false;
            }
            ShippingAddressesEntity billingAddressesEntity = new ShippingAddressesEntity(this.getWeblisketSession().getUserName());
            BasicArrayList streetAddressList = billingAddressesEntity.get();
            if (streetAddressList == null)
            {
                return false;
            }
            int32 size = streetAddressList.size();
            for (int32 index = 0; index < size; index++)
            {
                StreetAddress aStreetAddress = ((StreetAddress)(Object)(streetAddressList.get(index)));
                if (JString.compareTo(aStreetAddress.getName(), ShippingAddressData.TAX) == 0)
                {
                    return false;
                }
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to validate", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public virtual String validationInfo()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(this.getTransformInfoInterface().getStoreName());
            TaxModuleInterface taxInterface = TaxFactory.getInstance().getInstance(this.abeClientInformation, storeFrontInterface);
            if (taxInterface == null)
            {
                stringBuffer.append_("Unable to Load Tax Component<br/>");
            }
            else
            {
                if (JR.same(taxInterface.isValid(this.streetAddress, storeFrontInterface), false))
                {
                    stringBuffer.append_("Unable to validate address with Tax Component<br/>");
                }
            }
            ShippingAddressesEntity billingAddressesEntity = new ShippingAddressesEntity(this.getWeblisketSession().getUserName());
            BasicArrayList streetAddressList = billingAddressesEntity.get();
            int32 size = streetAddressList.size();
            for (int32 index = 0; index < size; index++)
            {
                StreetAddress aStreetAddress = ((StreetAddress)(Object)(streetAddressList.get(index)));
                if (JString.compareTo(aStreetAddress.getName(), ShippingAddressData.TAX) == 0)
                {
                    stringBuffer.append_("Not a valid tax location<br/>");
                }
            }
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to create validateInfo", this, "validationInfo()", e);
            }
            return "Error Creating ValidationInfo";
        }
        }
    

        public virtual Document toValidationInfoDoc()
        {
        return null;
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

