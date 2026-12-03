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

    public class InventoryHelper : TagHelper
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public WeblisketSession weblisketSession;
        public HttpServletResponse response;
        public HttpServletRequest request;
        public StreetAddress streetAddress;
        public String id;
        public SearchRequest searchRequest;

        public void jfields_InventoryHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
        }
    

        public this(HashMap propertiesHashMap, PageContext pageContext)
        {
            this.jfields_InventoryHelper();
        this.response = ((HttpServletResponse)(Object)(pageContext.getResponse()));
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        String storeName = ((String)(Object)(propertiesHashMap.get(StoreFrontData.getInstance().NAME)));
        String xslFile = ((String)(Object)(propertiesHashMap.get(TransformInfoData.getInstance().TEMPLATEFILENAME)));
        if (storeName != null)
        {
            StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(storeName);
            String contentType = AcceptableResponseGenerator.getInstance().get(this.request);
            SearchParams searchParams = new SearchParams(this.request);
            this.searchRequest = new SearchRequest(storeFrontInterface, searchParams, xslFile, contentType, propertiesHashMap, pageContext);
        }
        this.getFormData();
        }
    

        public void getFormData()
        {
        this.id = this.request.getParameter(this.basicItemData.ID);
        }
    

        public virtual String viewSummary()
        {
        {
            InventoryViewSearchInterface inventoryViewSearchInterface = InventoryViewFactory.getInstance(this.searchRequest);
            String result = inventoryViewSearchInterface.getProduct(this.id);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF("Successfull Inventory View Summary", this, "viewSummary()");
            }
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to View Summary";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "viewSummary()", e);
            }
            return JR.cat(JR.cat(JR.cat(JR.cat(JR.str(error), "<br>"), "Exception: "), JR.str(e)), "<br>");
        }
        }
    

        public virtual String search()
        {
        {
            StringUtil stringUtil = StringUtil.getInstance();
            String keywords = ((String)(Object)(this.searchRequest.getParams().get().get(this.basicItemData.KEYWORDS)));
            if ((keywords == null) || (JString.compareTo(keywords, stringUtil.EMPTY_STRING) == 0))
            {
                return "Please enter a keyword in the search field above the Search button.";
            }
            InventoryViewSearchInterface inventoryViewSearchInterface = InventoryViewFactory.getInstance(this.searchRequest);
            String result = inventoryViewSearchInterface.searchSingleDynamicPage();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF("Successful Inventory Dynamic Search", this, "searchSingleDynamicPage()");
            }
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to search Inventory by keyword";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "searchSingleDynamicPage()", e);
            }
            return JR.cat(JR.cat(JR.cat(JR.cat(JR.str(error), "<br>"), "Exception: "), JR.str(e)), "<br>");
        }
        }
    }
}

