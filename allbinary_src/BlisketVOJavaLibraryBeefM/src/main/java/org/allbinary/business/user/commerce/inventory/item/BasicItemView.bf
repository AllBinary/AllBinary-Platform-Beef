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

    public class BasicItemView : DomNodeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public BasicItemData basicItemData;
        public ItemInterface itemInterface;
        public BasicArrayList vector;

        public void jfields_BasicItemView()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.basicItemData = BasicItemData.getInstance();
        }
    

        public this(ItemInterface itemInterface, BasicArrayList vector)
        {
            this.jfields_BasicItemView();
        this.itemInterface = itemInterface;
        this.vector = vector;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING))
        {
            this.logUtil.putF(this.commonStrings.START, this, "toXmlNode");
        }
        HashMap hashMap = this.itemInterface.toHashMap();
        String EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
        hashMap.put(this.basicItemData.IMAGE, EMPTY_STRING);
        StringUtil stringUtil = StringUtil.getInstance();
        Set keySet = hashMap.keySet();
        Node node = document.createElement(this.basicItemData.ITEM);
        Object[] nameArray = keySet.toArray();
        int32 size2 = ((int32)nameArray.Count);
        for (int32 index = 0; index < size2; index++)
        {
            String name = ((String)(Object)(nameArray[index]));
            String value = ((String)(Object)(hashMap.get(name)));
            value = stringUtil.getNonNull(value);
            node.appendChild(ModDomHelper.createNameValueNodes(document, name, value));
        }
        Node totalNode = ModDomHelper.createNameValueNodes(document, this.basicItemData.TOTAL, JR.toString(this.itemInterface.getTotal()));
        node.appendChild(totalNode);
        int32 size = this.vector.size();
        for (int32 index = 0; index < size; index++)
        {
            DomNodeInterface domNodeInterface = ((DomNodeInterface)(Object)(this.vector.get(index)));
            Node customNode = domNodeInterface.toXmlNode(document);
            node.appendChild(customNode);
        }
        return node;
        }
    

        public virtual Document toXmlDoc()
        {
        return null;
        }
    

        public virtual String view()
        {
        return null;
        }
    }
}

