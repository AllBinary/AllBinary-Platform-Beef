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

    public class BasketTag : CustomTagSupport
    {
        public LogUtil logUtil;
        public String command;
        public String storeName;
        public HashMap propertiesHashMap;

        public void jfields_BasketTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_BasketTag();
        }
    

        public virtual void setCommand(String command)
        {
        this.command = command;
        }
    

        public virtual void setStoreName(String value)
        {
        this.storeName = value;
        }
    

        public bool isBasketEmpty()
        {
        {
            Object anyType = new BasketHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            Method method = JR.getClass(anyType).getMethod("isBasketEmpty", null);
            Object emptyBoolean = ((Object)(method.invoke(anyType, null)));
            return JR.booleanValue(emptyBoolean);
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            { JR.Throw(e); return default; }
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
    

        public bool addItemToBasket()
        {
        {
            Object anyType = new BasketRequestHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            Method method = JR.getClass(anyType).getMethod("addItemToBasket", null);
            Object emptyBoolean = ((Object)(method.invoke(anyType, null)));
            return JR.booleanValue(emptyBoolean);
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to add item from Basket";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "addItemToBasket()", e);
            }
            return false;
        }
        }
    

        public bool removeItemFromBasket()
        {
        {
            Object anyType = new BasketRequestHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            Method method = JR.getClass(anyType).getMethod("removeItemFromBasket", null);
            Object emptyBoolean = ((Object)(method.invoke(anyType, null)));
            return JR.booleanValue(emptyBoolean);
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to remove item from Basket";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "removeItemFromBasket()", e);
            }
            return false;
        }
        }
    

        public bool adjustBasket()
        {
        {
            Object anyType = new BasketRequestHelperFactory().getInstance(this.propertiesHashMap, this.pageContext);
            Method method = JR.getClass(anyType).getMethod("adjustBasket", null);
            Object emptyBoolean = ((Object)(method.invoke(anyType, null)));
            return JR.booleanValue(emptyBoolean);
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to Adjust Basket";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "adjustBasket()", e);
            }
            return false;
        }
        }
    

        public virtual int32 doStartTag()
        {
        {
            if (this.command != null)
            {
                this.propertiesHashMap = StdUtil.getInstance().createHashMap();
                this.propertiesHashMap.put(StoreFrontData.getInstance().NAME, this.storeName);
                if (JString.compareTo(this.command, BasketData.INSERT) == 0)
                {
                    if (!(this.addItemToBasket()))
                    {
                        this.pageContext.getOut().println("Item is not currently being sold.<p/>");
                    }
                }
                else if (JString.compareTo(this.command, BasketData.DELETE) == 0)
                {
                    this.removeItemFromBasket();
                }
                else if (JString.compareTo(this.command, BasketData.ADJUST) == 0)
                {
                    this.adjustBasket();
                }
                else if (JString.compareTo(this.command, BasketData.ISEMPTY) == 0)
                {
                    if (this.isBasketEmpty())
                    {
                        return this.EVAL_BODY_INCLUDE;
                    }
                    else
                    {
                        return BasketTag.SKIP_BODY;
                    }
                }
            }
            return BasketTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return BasketTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return BasketTag.SKIP_BODY;
        }
        }
    }
}

