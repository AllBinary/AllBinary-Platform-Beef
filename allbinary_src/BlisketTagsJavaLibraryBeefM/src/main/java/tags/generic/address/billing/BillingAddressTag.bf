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

    public class BillingAddressTag : StoreValidationTransformTag
    {
    

        public this()
        {
        }
    

        public override int32 doStartTag()
        {
        {
            if (this.getCommand() != null)
            {
                if (JString.compareTo(this.getCommand(), GLOBALS2.VIEW) == 0)
                {
                    this.setName("Basic Billing Address View");
                    this.setObjectFile("views.generic.address.billing.ValidationView");
                }
                else if (JString.compareTo(this.getCommand(), GLOBALS2.EDIT) == 0)
                {
                    this.setName("Basic Billing Address View");
                    this.setObjectFile("views.generic.address.billing.EditValidationView");
                }
                else if (JString.compareTo(this.getCommand(), GLOBALS2.NEW) == 0)
                {
                    this.setName("Basic Billing Address View");
                    this.setObjectFile("views.generic.address.billing.NewValidationView");
                }
                else if (JString.compareTo(this.getCommand(), this.commonStrings.INSERT) == 0)
                {
                    this.setName("Basic Billing Address View");
                    this.setObjectFile("views.generic.address.billing.AddValidationView");
                }
                else if (JString.compareTo(this.getCommand(), this.commonStrings.DELETE) == 0)
                {
                    this.setName("Basic Billing Address View");
                    this.setObjectFile("views.generic.address.billing.DeleteValidationView");
                }
                else if (JString.compareTo(this.getCommand(), BillingAddressData.SELECT) == 0)
                {
                    this.setName("Basic Billing Address View");
                    this.setObjectFile("views.generic.address.billing.SelectValidationView");
                }
                else if (JString.compareTo(this.getCommand(), BillingAddressData.SETTOSHIPPINGADDRESS) == 0)
                {
                    this.setName("Basic Billing Address View");
                    this.setObjectFile("views.generic.address.billing.SetValidationView");
                }
                else
                {
                    { JR.Throw(new JException(JR.cat("No Such View Command: ", JR.str(this.getCommand())))); return default; }
                }
                return base.doStartTag();
            }
            { JR.Throw(new JException("Command Null")); return default; }
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return BillingAddressTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return BillingAddressTag.SKIP_BODY;
        }
        }
    }
}

