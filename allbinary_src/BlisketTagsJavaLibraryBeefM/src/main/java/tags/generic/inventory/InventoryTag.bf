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

    public class InventoryTag : StoreValidationTransformTag
    {
        public LogUtil logUtil;

        public void jfields_InventoryTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this() : base()
        {
            this.jfields_InventoryTag();
        
        }
    

        public void search()
        {
        {
            Object anyType = InventoryHelperFactory.getInstance(this.getPropertiesHashMap(), this.pageContext);
            String addressHelperClass = JR.getClass(anyType);
            Method method = addressHelperClass.getMethod("search", null);
            String result = ((String)(Object)(method.invoke(anyType, null)));
            this.pageContext.getOut().print(result);
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to search Inventory by keyword";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "search()", e);
            }
            {
                this.pageContext.getOut().print(JR.cat(JR.str(error), "<br>"));
                this.pageContext.getOut().print(JR.cat(JR.cat("Exception: ", JR.str(e)), "<br>"));
            }
            if (JR.jcatching)
            {
                JException e2 = (JException)(JR.jcaught);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR))
                {
                    this.logUtil.put("Exception in Exception Handling", this, "search()", e);
                }
            }
        }
        }
    

        public void viewSummary()
        {
        {
            Object anyType = InventoryHelperFactory.getInstance(this.getPropertiesHashMap(), this.pageContext);
            String helperClass = JR.getClass(anyType);
            Method method = helperClass.getMethod("viewSummary", null);
            String result = ((String)(Object)(method.invoke(anyType, null)));
            this.pageContext.getOut().print(result);
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to View Summary";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "viewSummary()", e);
            }
            {
                this.pageContext.getOut().print(JR.cat(JR.str(error), "<br>"));
                this.pageContext.getOut().print(JR.cat(JR.cat("Exception: ", JR.str(e)), "<br>"));
            }
            if (JR.jcatching)
            {
                JException e2 = (JException)(JR.jcaught);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR))
                {
                    this.logUtil.put("Exception in Exception Handling", this, "viewSummary())", e);
                }
            }
        }
        }
    

        public override int32 doStartTag()
        {
        {
            if (this.getCommand() != null)
            {
                if (JString.compareTo(this.getCommand(), GLOBALS2.SEARCH) == 0)
                {
                    this.setName("Basic Search Inventory View");
                    this.setObjectFile("views.generic.inventory.AutoSearchValidationInventoryView");
                    this.search();
                    return InventoryTag.EVAL_BODY_INCLUDE;
                }
                else if (JString.compareTo(this.getCommand(), GLOBALS2.VIEWSUMMARY) == 0)
                {
                    this.setName("Basic Inventory View");
                    this.setObjectFile("views.generic.inventory.AutoValidationInventoryView");
                    this.viewSummary();
                    return InventoryTag.EVAL_BODY_INCLUDE;
                }
                else if (JString.compareTo(this.getCommand(), GLOBALS2.VIEW) == 0)
                {
                    this.setName("Basic Inventory View");
                    this.setObjectFile("views.generic.inventory.AutoValidationInventoryView");
                    return base.doStartTag();
                }
                else
                {
                    { JR.Throw(new JException(JR.cat("No Such View Command: ", JR.str(this.getCommand())))); return default; }
                }
            }
            { JR.Throw(new JException("Command Null")); return default; }
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return InventoryTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return InventoryTag.SKIP_BODY;
        }
        }
    }
}

