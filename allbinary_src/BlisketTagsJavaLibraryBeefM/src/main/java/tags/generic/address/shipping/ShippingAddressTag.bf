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

    public class ShippingAddressTag : StoreValidationTransformTag
    {
        public String value;
    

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
                    this.setName("Basic Shipping Address View");
                    this.setObjectFile("views.generic.address.shipping.ViewShippingAddressesView");
                }
                else if (JString.compareTo(this.getCommand(), GLOBALS2.EDIT) == 0)
                {
                    this.setName("Basic Shipping Address View");
                    this.setObjectFile("views.generic.address.shipping.EditShippingAddressesView");
                }
                else if (JString.compareTo(this.getCommand(), GLOBALS2.NEW) == 0)
                {
                    this.setName("Basic Shipping Address View");
                    this.setObjectFile("views.generic.address.shipping.NewShippingAddressesView");
                }
                else if (JString.compareTo(this.getCommand(), this.commonStrings.INSERT) == 0)
                {
                    this.setName("Basic Shipping Address View");
                    this.setObjectFile("views.generic.address.shipping.AddShippingAddressesView");
                }
                else if (JString.compareTo(this.getCommand(), this.commonStrings.DELETE) == 0)
                {
                    this.setName("Basic Shipping Address View");
                    this.setObjectFile("views.generic.address.shipping.DeleteShippingAddressesView");
                }
                else if (JString.compareTo(this.getCommand(), ShippingAddressData.SELECT) == 0)
                {
                    this.setName("Basic Shipping Address View");
                    this.setObjectFile("views.generic.address.shipping.SelectShippingAddressesView");
                }
                else if (JString.compareTo(this.getCommand(), ShippingAddressData.SETTOBILLINGADDRESS) == 0)
                {
                    this.setName("Basic Shipping Address View");
                    this.setObjectFile("views.generic.address.shipping.SetShippingAddressesView");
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
            return ShippingAddressTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return ShippingAddressTag.SKIP_BODY;
        }
        }
    }
}

