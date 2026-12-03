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

    public class BasketRequestHelper : TagHelper
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public WeblisketSession weblisketSession;
        public StoreFrontInterface storeFrontInterface;
        public HashMap propertiesHashMap;
        public PageContext pageContext;
        public HttpServletRequest request;
        public String id;
        public String num;
        public int32 MAX;

        public void jfields_BasketRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
            this.MAX = 200;
        }
    

        public this(HashMap propertiesHashMap, PageContext pageContext)
        {
            this.jfields_BasketRequestHelper();
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        String storeName = ((String)(Object)(propertiesHashMap.get(StoreFrontData.getInstance().NAME)));
        if (storeName != null)
        {
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName);
        }
        else
        {
            this.storeFrontInterface = new StoreFront();
        }
        this.weblisketSession = new WeblisketSession(propertiesHashMap, pageContext);
        this.getFormData();
        }
    

        public void getFormData()
        {
        this.id = this.request.getParameter(this.basicItemData.ID);
        this.num = this.request.getParameter(BasketData.ITEMTOTALINBASKET);
        }
    

        public virtual Object addItemToBasket()
        {
        {
            if ((this.id != null) && (this.num != null))
            {
                BasketInterface basket = this.weblisketSession.getOrder().getBasket();
                if (InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.id) == null)
                {
                    return false;
                }
                basket.addItem(this.id, this.num);
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF("Successfully added item to Basket", this, "addItemToBasket()");
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "addItemToBasket()", e);
            }
            return false;
        }
        }
    

        public virtual Object removeItemFromBasket()
        {
        {
            if (this.id != null)
            {
                BasketInterface basket = this.weblisketSession.getOrder().getBasket();
                basket.removeItem(this.id);
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF("Successfully removed item from Basket", this, "removeItemFromBasket()");
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "removeItemFromBasket()", e);
            }
            return false;
        }
        }
    

        public virtual Object adjustBasket()
        {
        {
            BasketInterface basket = this.weblisketSession.getOrder().getBasket();
            if ((this.id != null) && (this.num != null))
            {
                basket.adjustItem(this.id, this.num);
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF("Successfull Adjusted Basket", this, "adjustBasket()");
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "adjustBasket()", e);
            }
            return false;
        }
        }
    }
}

