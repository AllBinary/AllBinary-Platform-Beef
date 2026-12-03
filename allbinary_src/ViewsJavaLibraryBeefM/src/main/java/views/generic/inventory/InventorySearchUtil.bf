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

    public class InventorySearchUtil
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public CommonPhoneStrings commonPhoneStrings;
        public BasicItemData basicItemData;
        public static InventorySearchUtil instance;

        static this()
        {
            InventorySearchUtil.instance = new InventorySearchUtil();
        }

        public this()
        {
            this.jfields_InventorySearchUtil();
        }

        public void jfields_InventorySearchUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.commonPhoneStrings = CommonPhoneStrings.getInstance();
            this.basicItemData = BasicItemData.getInstance();
        }
    

        public static InventorySearchUtil getInstance()
        {
        return InventorySearchUtil.instance;
        }
    

        public virtual BasicArrayList getBasicItemIdColumn(SearchRequest searchRequest)
        {
        InventoryEntity inventoryEntityInterface = InventoryEntityFactory.getInstance().getInventoryEntityInstance();
        StoreFrontInterface storeFrontInterface = searchRequest.getStoreFront();
        InventoryColumnUtil inventorySearchUtil = InventoryColumnUtil.getInstance();
        BasicArrayList column = inventorySearchUtil.getColumnWhereLike(inventoryEntityInterface, storeFrontInterface.getCategoryPath(), this.basicItemData.ID);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING))
        {
            this.logUtil.putF(JR.cat("Number Of Items Found: ", JR.str(column.size())), this, "search");
        }
        BasicArrayList subStoreVector = storeFrontInterface.getSubStores();
        int32 size = subStoreVector.size();
        for (int32 index = 0; index < size; index++)
        {
            String subStore = ((String)(Object)(subStoreVector.get(index)));
            BasicArrayList substoreIdColumn = inventorySearchUtil.getColumnWhereLike(inventoryEntityInterface, subStore, this.basicItemData.ID);
            column.addAllList(substoreIdColumn);
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING))
        {
            this.logUtil.putF(JR.cat("Number Of Items Found Including SubStores: ", JR.str(column.size())), this, "search");
        }
        return column;
        }
    

        public String getNoResults(TransformDocumentInterface viewDocumentInterface, Node inventoryNode)
        {
        inventoryNode.appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData.TOTAL_NUMBER_PAGES, this.commonPhoneStrings.ZERO));
        inventoryNode.appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData.TOTAL_NUMBER_ITEMS, this.commonPhoneStrings.ZERO));
        String success = XmlDocumentHelper.toString(viewDocumentInterface.getDoc());
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING))
        {
            this.logUtil.putF(JR.cat("No Results Xml: ", JR.str(success)), this, "search");
        }
        return success;
        }
    

        public virtual String[] search(AbeClientInformationInterface abeClientInformation, SearchRequest searchRequest, BasicArrayList column)
        {
        {
            InventoryEntity inventoryEntityInterface = InventoryEntityFactory.getInstance().getInventoryEntityInstance();
            SearchParams searchParams = searchRequest.getParams();
            int32 startPage = searchParams.getStartPageInt().intValue();
            int32 endPage = searchParams.getEndPageInt().intValue();
            int32 pageLength = searchParams.getLengthInt().intValue();
            int32 savedPagesInRange = 0;
            HashMap columnValueHashMap = searchParams.get();
            String keyword = new Replace("-", CommonSeps.getInstance().SPACE).all(((String)(Object)(columnValueHashMap.get(this.basicItemData.KEYWORDS))));
            if (StringValidationUtil.getInstance().isEmpty(keyword))
            {
                return null;
            }
            StringMaker stringBuffer = new StringMaker();
            if (startPage >= 0)
            {
                if (pageLength == 0)
                {
                    pageLength = SearchData.DEFAULT_PAGE_LENGTH;
                }
                int32 MAXPAGES = 100;
                String[] productListingPages = new String[MAXPAGES];
                Document[] documents = new Document[MAXPAGES];
                Node[] inventoryNodes = new Node[MAXPAGES];
                keyword = JString.toUpperCase(keyword);
                int32 lastPage = -1;
                int32 numberOfResultsOnCurrentPage = 0;
                int32 numberOfResults = 0;
                TransformDocumentInterface viewDocumentInterface = TransformStoreDocumentFactory.getInstance(searchRequest);
                Node inventoryNode = viewDocumentInterface.getDoc().createElement(InventoryData.INVENTORY);
                viewDocumentInterface.getBaseNode().appendChild(inventoryNode);
                inventoryNode.appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData.PAGE, JR.toString(JR.boxInteger(startPage))));
                if (searchRequest.getFileBaseName() != null)
                {
                    inventoryNode.appendChild(searchRequest.getFileBaseNameNode(viewDocumentInterface.getDoc()));
                }
                int32 currentPage = -1;
                int32 size = column.size();
                for (int32 index = 0; index < size; index++)
                {
                    String product = JString.newString(((String)(Object)(column.get(index))));
                    ItemInterface itemInterface = inventoryEntityInterface.getItem(product);
                    String keywords = itemInterface.getKeywords();
                    keywords = JString.toUpperCase(keywords);
                    if (JString.indexOf(keywords, keyword) != (-1))
                    {
                        if (((currentPage + 1) >= startPage) && ((currentPage + 1) <= endPage))
                        {
                            Node itemNode = new BasicItemView(itemInterface, new BasicArrayListD()).toXmlNode(viewDocumentInterface.getDoc());
                            itemNode.appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface.getDoc(), BasketData.ITEMTOTALINBASKET, this.commonPhoneStrings.ONE));
                            inventoryNode.appendChild(itemNode.cloneNode(true));
                        }
                        currentPage = ((numberOfResults + 1) / pageLength) - 1;
                        numberOfResultsOnCurrentPage++;
                        if (lastPage < currentPage)
                        {
                            if ((currentPage >= startPage) && (currentPage <= endPage))
                            {
                                inventoryNode.appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, JR.toString(JR.boxInteger(numberOfResultsOnCurrentPage))));
                                documents[currentPage] = viewDocumentInterface.getDoc();
                                inventoryNodes[currentPage] = inventoryNode;
                                savedPagesInRange++;
                                viewDocumentInterface = TransformStoreDocumentFactory.getInstance(searchRequest);
                                inventoryNode = viewDocumentInterface.getDoc().createElement(InventoryData.INVENTORY);
                                viewDocumentInterface.getBaseNode().appendChild(inventoryNode);
                                inventoryNode.appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData.PAGE, JR.toString(JR.boxInteger(currentPage + 1))));
                                if (searchRequest.getFileBaseName() != null)
                                {
                                    inventoryNode.appendChild(searchRequest.getFileBaseNameNode(viewDocumentInterface.getDoc()));
                                }
                            }
                            lastPage = currentPage;
                            numberOfResultsOnCurrentPage = 0;
                        }
                        numberOfResults++;
                        if (lastPage >= (MAXPAGES - 1))
                        {
                            break;
                        }
                    }
                }
                if ((numberOfResultsOnCurrentPage > 0) && (((currentPage + 1) >= startPage) && ((currentPage + 1) <= endPage)))
                {
                    inventoryNode.appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface.getDoc(), SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, JR.toString(JR.boxInteger(numberOfResultsOnCurrentPage - 1))));
                    documents[lastPage + 1] = viewDocumentInterface.getDoc();
                    inventoryNodes[lastPage + 1] = inventoryNode;
                    savedPagesInRange++;
                }
                if (numberOfResultsOnCurrentPage > 0)
                {
                    lastPage++;
                }
                if (endPage > (MAXPAGES - 1))
                {
                    endPage = MAXPAGES - 1;
                }
                for (int32 index = startPage; index <= endPage; index++)
                {
                    if (index <= lastPage)
                    {
                        Document tempDocument = documents[index];
                        inventoryNodes[index].appendChild(ModDomHelper.createNameValueNodes(tempDocument, SearchData.TOTAL_NUMBER_PAGES, JR.toString(JR.boxInteger(lastPage + 1))));
                        inventoryNodes[index].appendChild(ModDomHelper.createNameValueNodes(tempDocument, SearchData.TOTAL_NUMBER_ITEMS, JR.toString(JR.boxInteger(numberOfResults))));
                        for (int32 pageIndex = 0; pageIndex <= lastPage; pageIndex++)
                        {
                            stringBuffer.delete_(0, stringBuffer.length());
                            stringBuffer.append_(searchRequest.getFileBaseName());
                            if (stringBuffer.length() > 0)
                            {
                                if (pageIndex != 0)
                                {
                                    stringBuffer.append_(JInteger.toString(pageIndex));
                                }
                                inventoryNodes[index].appendChild(ModDomHelper.createNameValueNodes(tempDocument, SearchData.PAGE_INFO, JInteger.toString(pageIndex), JR.toString(stringBuffer)));
                            }
                            else
                            {
                                inventoryNodes[index].appendChild(ModDomHelper.createNameValueNodes(tempDocument, SearchData.PAGE_INFO, JInteger.toString(pageIndex), SearchData.SEARCH));
                            }
                        }
                        String success = XmlDocumentHelper.toString(tempDocument);
                        productListingPages[index] = new StoreTransformer(abeClientInformation, ((TransformInfoInterface)(Object)(new TransformInfoHttpSearch(searchRequest)))).translate(success);
                    }
                }
                if (savedPagesInRange == 0)
                {
                    String result = this.getNoResults(viewDocumentInterface, inventoryNode);
                    productListingPages[0] = new StoreTransformer(abeClientInformation, new TransformInfoHttpSearch(searchRequest)).translate(result);
                }
                return productListingPages;
            }
            else
            {
                return null;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "search", e);
            }
            return null;
        }
        }
    }
}

