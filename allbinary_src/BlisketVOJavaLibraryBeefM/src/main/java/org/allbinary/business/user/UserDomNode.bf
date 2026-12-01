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

    public class UserDomNode : DomNodeInterface
    {
        public TableMappingInterface dataMappingInterface;
    

        public this(TableMappingInterface dataMappingInterface)
        {
        this.dataMappingInterface = dataMappingInterface;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        String EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
        HashMap hashMap = this.dataMappingInterface.toHashMap();
        hashMap.put(EntryData.getInstance().LASTMODIFIED, EMPTY_STRING);
        hashMap.put(EntryData.getInstance().ENCRYPTION, EMPTY_STRING);
        hashMap.put(UserData.PASSWORD, EMPTY_STRING);
        return ModDomHelper.createNameValueNodes(document, UserData.NAME, hashMap);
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

