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

    public class StoreFrontOrdersHistoryStatisticsView : DomNodeInterface
    {
        public StoreFrontOrdersHistoryStatisticsInterface storeFrontOrdersHistoryStatisticsInterface;
    

        public this(StoreFrontOrdersHistoryStatisticsInterface storeFrontOrdersHistoryStatisticsInterface)
        {
        this.storeFrontOrdersHistoryStatisticsInterface = storeFrontOrdersHistoryStatisticsInterface;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        HashMap hashMap = this.storeFrontOrdersHistoryStatisticsInterface.toHashMap();
        Node node = ModDomHelper.createNameValueNodes(document, StoreFrontOrdersHistoryStatisticsData.getInstance().NAME, hashMap);
        return node;
        }
    }
}

