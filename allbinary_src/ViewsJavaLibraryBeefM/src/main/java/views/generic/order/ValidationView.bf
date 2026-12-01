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

    public class ValidationView : OrderView, ValidationComponentInterface
    {
        public LogUtil logUtil;

        public void jfields_ValidationView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_ValidationView();
        
        }
    

        public virtual Object isValid()
        {
        {
            Object valid = true;
            if (JR.same(this.order.isIdValid(), false))
            {
                return false;
            }
            else
            {
                this.orderHistory = OrderHistoryFactory.getInstance(this.order.getId());
                if ((this.orderHistory == null) || (JR.same(this.orderHistory.isValid(), false)))
                {
                    return false;
                }
                OrderItemsEntity orderItems = new OrderItemsEntity();
                this.basketReview = orderItems.getBasketReview(this.order.getId());
                if ((this.basketReview == null) || (JR.same(this.basketReview.isValid(), false)))
                {
                    return false;
                }
            }
            return valid;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public virtual String validationInfo()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            if (JR.same(this.order.isIdValid(), false))
            {
                stringBuffer.append_(this.order.getIdValidationInfo());
            }
            else
            {
                this.orderHistory = OrderHistoryFactory.getInstance(this.order.getId());
                if ((this.orderHistory == null) || (JR.same(this.orderHistory.isValid(), false)))
                {
                    stringBuffer.append_("Order History data error for: ");
                    stringBuffer.append_(this.order.getId());
                    stringBuffer.append_("<br />");
                }
                OrderItemsEntity orderItems = new OrderItemsEntity();
                this.basketReview = orderItems.getBasketReview(this.order.getId());
                if (this.basketReview == null)
                {
                    stringBuffer.append_("Order Items data error - does not exist for: ");
                    stringBuffer.append_(this.order.getId());
                    stringBuffer.append_("<br />");
                }
                else if (JR.same(this.basketReview.isValid(), false))
                {
                    stringBuffer.append_("Order Items data error - not valid for: ");
                    stringBuffer.append_(this.order.getId());
                    stringBuffer.append_("<br />");
                }
            }
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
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

