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

    public class ProductListing : ProductListingInterface
    {
        public LogUtil logUtil;
        public Directory directory;
        public BasicItemData basicItemData;
        public StoreFrontsEntity storeFronts;
        public StaticPagesEntity staticPages;
        public InventoryEntity inventory;
        public SearchRequest searchRequest;
        public String INVENTORY;

        public void jfields_ProductListing()
        {
            this.logUtil = LogUtil.getInstance();
            this.directory = Directory.getInstance();
            this.basicItemData = BasicItemData.getInstance();
            this.INVENTORY = ".InventoryView";
        }
    

        public this(SearchRequest searchRequest)
        {
            this.jfields_ProductListing();
        this.searchRequest = searchRequest;
        this.storeFronts = new StoreFrontsEntity();
        this.staticPages = new StaticPagesEntity();
        this.inventory = new InventoryEntity();
        }
    

        public HashSet getHashSet(StoreFrontInterface storeFront)
        {
        InventoryColumnUtil inventoryColumnUtil = InventoryColumnUtil.getInstance();
        BasicArrayList keywords = inventoryColumnUtil.getColumnWhereLike(this.inventory, storeFront.getCategoryPath(), this.basicItemData.KEYWORDS);
        BasicArrayList subStoreVector = storeFront.getSubStores();
        int32 size = subStoreVector.size();
        for (int32 index = 0; index < size; index++)
        {
            String subStore = ((String)(Object)(subStoreVector.get(index)));
            BasicArrayList substoreKeywords = inventoryColumnUtil.getColumnWhereLike(this.inventory, JR.cat(JR.str(AbPathData.getInstance().SEPARATOR), JR.str(subStore)), this.basicItemData.CATEGORY);
            keywords.addAllList(substoreKeywords);
        }
        UniqueTokens uniqueTokens = new UniqueTokens();
        HashSet keywordHashSet = uniqueTokens.getWhithoutDashesAndSkipNumberOnlyTokens(keywords);
        return keywordHashSet;
        }
    

        public void savePage(String file, String data)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().STATICPAGEGENERATIONLOGGING))
        {
            this.logUtil.putF(JR.cat("Creating File: ", JR.str(file)), this, "generateAll()");
        }
        AbFile newFile = AbFile.createAbFile(file);
        if (newFile.exists())
        {
            newFile.delete_();
        }
        newFile.createNewFile();
        if (newFile.exists())
        {
            AbDataOutputStream idOutData = DataOutputStreamFactory.getInstance().getInstanceForAbFile(newFile);
            idOutData.writeBytes(data);
            idOutData.flush();
            StreamUtil.getInstance().close(idOutData);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().STATICPAGEGENERATIONLOGGING))
            {
                this.logUtil.putF(JR.cat("Wrote Total Bytes: ", JR.str(newFile.length())), this, "generateAll()");
            }
        }
        else
        {
            { JR.Throw(new JException(JR.cat("Could Not Create: ", JR.str(file)))); return; }
        }
        }
    

        public void create(String keywordData, HashMap keywordFilenameHashMap, BasicArrayList vector, AbPath staticPath)
        {
        StringMaker stringBuffer = new StringMaker();
        HashMap hashMap = SpecialCharacterUtil.getHashMap();
        hashMap.put(CommonSeps.getInstance().SPACE, StringUtil.getInstance().EMPTY_STRING);
        String pageName = new Replace(hashMap).all(keywordData);
        SearchParams searchParams = this.searchRequest.getParams();
        searchParams.add(this.basicItemData.KEYWORDS, keywordData);
        searchParams.setStartPage(CommonPhoneStrings.getInstance().ZERO);
        this.searchRequest.setParams(searchParams);
        this.searchRequest.setFileBaseName(pageName);
        AbeClientInformationInterface abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        InventorySearchUtil inventorySearchUtil = InventorySearchUtil.getInstance();
        String[] productListingPages = inventorySearchUtil.search(abeClientInformation, this.searchRequest, vector);
        for (int32 index = 0; index < ((int32)productListingPages.Count); index++)
        {
            if (productListingPages[index] == null)
            {
                break;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().STATICPAGEGENERATIONLOGGING))
            {
                this.logUtil.putF(JR.cat("Saving Listing: ", JR.str(index)), this, "generateAll()");
            }
            String indexStr = StringUtil.getInstance().EMPTY_STRING;
            if (index > 0)
            {
                indexStr = JR.toString(JR.boxInteger(index));
            }
            keywordFilenameHashMap.put(keywordData, JR.cat(JR.str(pageName), JR.str(indexStr)));
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_(JR.toString(staticPath));
            stringBuffer.append_(pageName);
            stringBuffer.append_(indexStr);
            stringBuffer.append_(AbPathData.getInstance().EXTENSION_SEP);
            stringBuffer.append_(InputOutputTypeData.getInstance().DEFAULT);
            String file = JR.toString(stringBuffer);
            if (!(this.directory.create(staticPath)))
            {
                { JR.Throw(new JException(JR.cat("Could Not Create Directory: ", JR.str(staticPath)))); return; }
            }
            this.savePage(file, productListingPages[index]);
        }
        }
    

        public void addStaticPageInfoToDatabase(StoreFrontInterface storeFront, HashMap keywordFilenameHashMap)
        {
        Set keywordHashSet = keywordFilenameHashMap.keySet();
        Object[] keywordArray = keywordHashSet.toArray();
        int32 size = ((int32)keywordArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            BasicArrayList insertVector = new BasicArrayListD();
            String keywordData = ((String)(Object)(keywordArray[index]));
            String fileName = ((String)(Object)(keywordFilenameHashMap.get(keywordData)));
            insertVector.add(storeFront.getName());
            insertVector.add(keywordData);
            insertVector.add(fileName);
            this.staticPages.insert(insertVector);
        }
        }
    

        public virtual String generateAll()
        {
        {
            StoreFrontInterface storeFront = this.searchRequest.getStoreFront();
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(URLGLOBALS.getWebappPath());
            stringBuffer.append_(storeFront.getName());
            stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
            stringBuffer.append_(storeFront.getStaticPath());
            AbPath staticPath = new AbPath(JR.toString(stringBuffer), StringUtil.getInstance().EMPTY_STRING);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().STATICPAGEGENERATIONLOGGING))
            {
                this.logUtil.putF(JR.cat("Store Static Pages Path: ", JR.str(staticPath)), this, "generateAll()");
            }
            HashSet keywordHashSet = this.getHashSet(storeFront);
            Object[] keywordArray = keywordHashSet.toArray();
            int32 size = ((int32)keywordArray.Count);
            HashMap keywordFilenameHashMap = StdUtil.getInstance().createHashMap();
            if (size == 0)
            {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_("Products For ");
                stringBuffer.append_(storeFront.getName());
                stringBuffer.append_(" Store Not Found");
                return JR.toString(stringBuffer);
            }
            InventorySearchUtil inventorySearchUtil = InventorySearchUtil.getInstance();
            BasicArrayList vector = inventorySearchUtil.getBasicItemIdColumn(this.searchRequest);
            for (int32 index = 0; index < size; index++)
            {
                String keywordData = ((String)(Object)(keywordArray[index]));
                if (JString.length(keywordData) > 1)
                {
                    this.create(keywordData, keywordFilenameHashMap, vector, staticPath);
                }
            }
            this.addStaticPageInfoToDatabase(storeFront, keywordFilenameHashMap);
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_("Static Files Generated Successfully For ");
            stringBuffer.append_(storeFront.getName());
            stringBuffer.append_(" it used packages ");
            stringBuffer.append_(storeFront.getPackageLocation());
            stringBuffer.append_(this.INVENTORY);
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual String generateAll(String storeName)
        {
            var storeName = storeName;
        {
            StringMaker stringBuffer = new StringMaker();
            if (storeName != null)
            {
                if (JString.compareTo(storeName, GLOBALS2.GENERATEALLSTORES) != 0)
                {
                    this.searchRequest.setStoreFront(this.storeFronts.getStoreFrontInterface(storeName));
                    stringBuffer.append_(this.generateAll());
                    stringBuffer.append_("<br />");
                }
                else
                {
                    BasicArrayList storeFrontVector = this.storeFronts.getStoreFrontNames();
                    int32 size = storeFrontVector.size();
                    for (int32 index = 0; index < size; index++)
                    {
                        storeName = ((String)(Object)(storeFrontVector.get(index)));
                        this.searchRequest.setStoreFront(this.storeFronts.getStoreFrontInterface(storeName));
                        stringBuffer.append_(this.generateAll());
                        stringBuffer.append_("<br />");
                    }
                }
            }
            else
            {
                return "Generation Failed No Store Specified<br/>";
            }
            stringBuffer.append_("All Static Pages Generated<br/>");
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    }
}

