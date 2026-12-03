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

    public class ShippingHelper : TagHelper
    {
        public LogUtil logUtil;
        public WeblisketSession weblisketSession;
        public StoreFrontInterface storeFrontInterface;
        public HashMap propertiesHashMap;
        public PageContext pageContext;
        public HttpServletRequest request;
        public String shippingType;

        public void jfields_ShippingHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_ShippingHelper();
        this.pageContext = pageContext;
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        String storeName = ((String)(Object)(hashMap.get(StoreFrontData.getInstance().NAME)));
        if (storeName != null)
        {
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName);
        }
        this.weblisketSession = new WeblisketSession(hashMap, pageContext);
        this.getFormData();
        }
    

        public void getFormData()
        {
        this.shippingType = this.request.getParameter(ShippingMethodData.NAME);
        }
    

        public virtual String setShippingType()
        {
        {
            String success = "Successfully Set Shipping Type";
            OrderInterface order = this.weblisketSession.getOrder();
            order.setShippingMethod(this.shippingType);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "setShippingType()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to view Shipping Type";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setShippingType()", e);
            }
            return error;
        }
        }
    }
}

