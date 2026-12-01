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

    public class EmailServerConfigurationMapping : TableMappingInterface
    {
        public EmailServerConfigurationInterface emailServerConfigurationInterface;
    

        public this(EmailServerConfigurationInterface emailServerConfigurationInterface)
        {
        this.emailServerConfigurationInterface = emailServerConfigurationInterface;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(EmailServerConfigurationData.SERVER, this.emailServerConfigurationInterface.getSmtpServer());
        hashMap.put(EmailServerConfigurationData.ACCOUNT, this.emailServerConfigurationInterface.getAccountName());
        hashMap.put(EmailServerConfigurationData.PASSWORD, this.emailServerConfigurationInterface.getPassword());
        return hashMap;
        }
    

        public virtual Object getKey()
        {
        return EmailServerConfigurationData.NAME;
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList vector = new BasicArrayListD();
        vector.add(this.emailServerConfigurationInterface.getSmtpServer());
        return vector;
        }
    }
}

