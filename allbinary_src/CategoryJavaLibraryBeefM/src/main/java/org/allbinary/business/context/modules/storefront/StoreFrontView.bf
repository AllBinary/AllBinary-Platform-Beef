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

    public class StoreFrontView : DomNodeInterface
    {
        public LogUtil logUtil;
        public StoreFrontInterface storeFrontInterface;

        public void jfields_StoreFrontView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(StoreFrontInterface storeFrontInterface)
        {
            this.jfields_StoreFrontView();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(JR.cat("Constructing: StoreFrontView for: ", JR.str(storeFrontInterface.getName())), this, commonStrings.GET_INSTANCE);
        }
        this.storeFrontInterface = storeFrontInterface;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        HashMap hashMap = this.storeFrontInterface.toHashMap();
        StoreFrontData storeFrontData = StoreFrontData.getInstance();
        hashMap.put(storeFrontData.CURRENTHOMEHOSTNAME, this.storeFrontInterface.getCurrentHomeHostName());
        hashMap.put(storeFrontData.CURRENTHOMEHOSTNAMEPATH, this.storeFrontInterface.getCurrentHomeHostNamePath());
        hashMap.put(storeFrontData.CURRENTHOSTNAME, this.storeFrontInterface.getCurrentHostName());
        hashMap.put(storeFrontData.CURRENTHOSTNAMEPATH, this.storeFrontInterface.getCurrentHostNamePath());
        hashMap.put(BasketData.NAME, this.storeFrontInterface.getBasketName());
        Node node = ModDomHelper.createNameValueNodes(document, storeFrontData.NAME, hashMap);
        return node;
        }
    }
}

