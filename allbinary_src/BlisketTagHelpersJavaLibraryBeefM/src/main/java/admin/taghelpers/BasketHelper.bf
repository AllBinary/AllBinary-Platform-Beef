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

    public class BasketHelper : TagHelper
    {
        public LogUtil logUtil;
        public WeblisketSession weblisketSession;
        public StoreFrontInterface storeFrontInterface;
        public HashMap propertiesHashMap;
        public PageContext pageContext;
        public int32 MAX;

        public void jfields_BasketHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.MAX = 200;
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_BasketHelper();
        this.propertiesHashMap = hashMap;
        this.pageContext = pageContext;
        String storeName = ((String)(Object)(this.propertiesHashMap.get(StoreFrontData.getInstance().NAME)));
        if (storeName != null)
        {
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName);
        }
        this.weblisketSession = new WeblisketSession(hashMap, pageContext);
        }
    

        public virtual Object isBasketEmpty()
        {
        {
            BasketInterface basket = this.weblisketSession.getOrder().getBasket();
            if (basket.getNumberOfItems().intValue() <= 0)
            {
                return true;
            }
            else
            {
                return false;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isBasketEmpty()", e);
            }
            return true;
        }
        }
    }
}

