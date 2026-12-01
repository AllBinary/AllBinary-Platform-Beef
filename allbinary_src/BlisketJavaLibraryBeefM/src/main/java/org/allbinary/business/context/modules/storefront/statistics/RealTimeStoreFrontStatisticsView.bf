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

    public class RealTimeStoreFrontStatisticsView : DomNodeInterface
    {
        public StoreFrontStatisticsInterface storeFrontStatisticsInterface;
        public UserRole userRole;
    

        public this(StoreFrontStatisticsInterface storeFrontStatisticsInterface, UserRole userRole)
        {
        this.storeFrontStatisticsInterface = storeFrontStatisticsInterface;
        this.userRole = userRole;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = document.createElement(StoreFrontStatisticsData.getInstance().NAME);
        StoreFrontAdvertisementsStatisticsInterface storeFrontAdvertisementsStatisticsInterface = this.storeFrontStatisticsInterface.getAdvertisements();
        DomNodeInterface storeFrontAdvertisementsStatisticsDomNodeInterface = new StoreFrontAdvertisementsStatisticsView(storeFrontAdvertisementsStatisticsInterface);
        node.appendChild(storeFrontAdvertisementsStatisticsDomNodeInterface.toXmlNode(document));
        StoreFrontInventoryStatisticsInterface storeFrontInventoryStatisticsInterface = this.storeFrontStatisticsInterface.getInventory();
        DomNodeInterface storeFrontInventoryStatisticsDomNodeInterface = new StoreFrontInventoryStatisticsView(storeFrontInventoryStatisticsInterface);
        node.appendChild(storeFrontInventoryStatisticsDomNodeInterface.toXmlNode(document));
        StoreFrontOrdersHistoryStatisticsInterface storeFrontOrdersHistoryStatisticsInterface = this.storeFrontStatisticsInterface.getOrders();
        DomNodeInterface storeFrontOrdersHistoryStatisticsDomNodeInterface = new StoreFrontOrdersHistoryStatisticsView(storeFrontOrdersHistoryStatisticsInterface);
        node.appendChild(storeFrontOrdersHistoryStatisticsDomNodeInterface.toXmlNode(document));
        if (JR.same(this.userRole, UserRoleFactory.getInstance().ADMINISTRATOR))
        {
            StoreFrontUsersStatisticsInterface storeFrontUsersStatisticsInterface = this.storeFrontStatisticsInterface.getUsers();
            DomNodeInterface storeFrontUsersStatisticsDomNodeInterface = new StoreFrontUsersStatisticsView(storeFrontUsersStatisticsInterface);
            node.appendChild(storeFrontUsersStatisticsDomNodeInterface.toXmlNode(document));
        }
        return node;
        }
    }
}

