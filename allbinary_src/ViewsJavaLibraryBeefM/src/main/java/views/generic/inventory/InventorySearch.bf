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

    public class InventorySearch : InventoryViewSearchInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public BasicItemData basicItemData;
        public SearchRequest searchRequest;

        public void jfields_InventorySearch()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.basicItemData = BasicItemData.getInstance();
        }
    

        public this(SearchRequest searchRequest) : base()
        {
            this.jfields_InventorySearch();
        
        this.searchRequest = searchRequest;
        }
    

        public virtual String searchSingleStaticPage()
        {
        {
            StoreFrontInterface storeFront = this.searchRequest.getStoreFront();
            SearchParams searchParams = this.searchRequest.getParams();
            HashMap columnValueHashMap = searchParams.get();
            String file = new StaticPagesEntity().getFile(storeFront.getName(), new Replace("-", CommonSeps.getInstance().SPACE).all(((String)(Object)(columnValueHashMap.get(this.basicItemData.KEYWORDS)))));
            if (StringValidationUtil.getInstance().isEmpty(file))
            {
                return null;
            }
            else
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_(storeFront.getCurrentHostName());
                stringBuffer.append_(storeFront.getCurrentHostNamePath());
                stringBuffer.append_(storeFront.getStaticPath());
                stringBuffer.append_(file);
                stringBuffer.append_(this.searchRequest.getParams().getEndPage());
                stringBuffer.append_(AbPathData.getInstance().EXTENSION_SEP);
                stringBuffer.append_(InputOutputTypeData.getInstance().DEFAULT);
                String filePath = new Replace(CommonSeps.getInstance().SPACE, "%20").all(JR.toString(stringBuffer));
                return filePath;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "searchSingleStaticPage", e);
            }
            { JR.Throw(new JException("Failed retrieve Single Product Page Static")); return default; }
        }
        }
    

        public virtual String searchSingleDynamicPage()
        {
        {
            String[] str = this.search();
            return str[this.searchRequest.getParams().getStartPageInt().intValue()];
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "searchSingleDynamicPage", e);
            }
            { JR.Throw(new JException("Failed retrieve Single Product Page Dynamically")); return default; }
        }
        }
    

        public virtual String[] search()
        {
        AbeClientInformationInterface abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        InventorySearchUtil inventorySearchUtil = InventorySearchUtil.getInstance();
        BasicArrayList vector = inventorySearchUtil.getBasicItemIdColumn(this.searchRequest);
        return inventorySearchUtil.search(abeClientInformation, this.searchRequest, vector);
        }
    

        public virtual String getProduct(String product)
        {
        AbeClientInformationInterface abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        return InventorySearchProductUtil.getInstance().getProduct(abeClientInformation, this.searchRequest, product);
        }
    }
}

