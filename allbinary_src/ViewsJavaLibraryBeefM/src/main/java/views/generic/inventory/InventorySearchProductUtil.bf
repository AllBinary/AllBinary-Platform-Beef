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

    public class InventorySearchProductUtil
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String ITEM_NOT_FOUND;
        public static InventorySearchProductUtil instance;

        static this()
        {
            InventorySearchProductUtil.instance = new InventorySearchProductUtil();
        }

        public this()
        {
            this.jfields_InventorySearchProductUtil();
        }

        public void jfields_InventorySearchProductUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.ITEM_NOT_FOUND = "Item Not Found.";
        }
    

        public static InventorySearchProductUtil getInstance()
        {
        return InventorySearchProductUtil.instance;
        }
    

        public virtual String getProduct(AbeClientInformationInterface abeClientInformation, SearchRequest searchRequest, String product)
        {
        {
            InventoryEntity inventoryEntityInterface = InventoryEntityFactory.getInstance().getInventoryEntityInstance();
            ItemInterface itemInterface = inventoryEntityInterface.getItem(product);
            if (itemInterface != null)
            {
                TransformDocumentInterface viewDocumentInterface = TransformStoreDocumentFactory.getInstance(searchRequest);
                viewDocumentInterface.getBaseNode().appendChild(new BasicItemView(itemInterface, new BasicArrayListD()).toXmlNode(viewDocumentInterface.getDoc()));
                String success = XmlDocumentHelper.toString(viewDocumentInterface.getDoc());
                String outputStr = new StoreTransformer(abeClientInformation, ((TransformInfoInterface)(Object)(new TransformInfoHttpSearch(searchRequest)))).translate(success);
                return outputStr;
            }
            else
            {
                return this.ITEM_NOT_FOUND;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "getProduct", e);
            }
            { JR.Throw(new JException("Failed to getProduct")); return default; }
        }
        }
    }
}

