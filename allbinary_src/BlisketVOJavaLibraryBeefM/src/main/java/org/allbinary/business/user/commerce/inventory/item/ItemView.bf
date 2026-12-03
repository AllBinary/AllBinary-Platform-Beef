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

    public class ItemView
    {
        public OrderItemInterface itemInterface;
        public BasicArrayList vector;
    

        public this(OrderItemInterface itemInterface, BasicArrayList vector)
        {
        this.itemInterface = itemInterface;
        this.vector = vector;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        HashMap hashMap = this.itemInterface.toHashMap();
        Set keySet = hashMap.keySet();
        Node node = document.createElement(ItemData.ITEM);
        BasicItemView basicItemView = new BasicItemView(this.itemInterface, this.vector);
        node.appendChild(basicItemView.toXmlNode(document));
        StringUtil stringUtil = StringUtil.getInstance();
        Object[] nameArray = keySet.toArray();
        int32 size = ((int32)nameArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            String name = ((String)(Object)(nameArray[index]));
            String value = ((String)(Object)(hashMap.get(name)));
            value = stringUtil.getNonNull(value);
            node.appendChild(ModDomHelper.createNameValueNodes(document, name, value));
        }
        Node shippingAddressNode = document.createElement(StreetAddressData.NAME);
        shippingAddressNode.appendChild(this.itemInterface.getShippingAddress().toXmlNode(document));
        return node;
        }
    }
}

