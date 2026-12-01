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

    public class PaymentTag : StoreValidationTransformTag
    {
    

        public this()
        {
        }
    

        public override int32 doStartTag()
        {
        {
            this.setName("Basic Payment View");
            this.setObjectFile("views.generic.payment.ValidationView");
            if (this.getCommand() != null)
            {
                if (((JString.compareTo(this.getCommand(), PaymentData.VIEW) == 0) || (JString.compareTo(this.getCommand(), PaymentData.CHANGE) == 0)) || (JString.compareTo(this.getCommand(), PaymentData.ADDNEW) == 0))
                {
                }
                else if (JString.compareTo(this.getCommand(), this.commonStrings.INSERT) == 0)
                {
                }
                else if (JString.compareTo(this.getCommand(), this.commonStrings.DELETE) == 0)
                {
                    return this.EVAL_BODY_INCLUDE;
                }
                else if (JString.compareTo(this.getCommand(), PaymentData.SELECT) == 0)
                {
                    return this.EVAL_BODY_INCLUDE;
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
            return PaymentTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return PaymentTag.SKIP_BODY;
        }
        }
    }
}

