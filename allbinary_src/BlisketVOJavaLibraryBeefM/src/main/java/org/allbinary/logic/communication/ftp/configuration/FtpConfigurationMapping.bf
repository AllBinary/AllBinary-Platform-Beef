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

    public class FtpConfigurationMapping : TableMappingInterface
    {
        public FtpConfigurationInterface ftpConfigurationInterface;
    

        public this(FtpConfigurationInterface ftpConfigurationInterface)
        {
        this.ftpConfigurationInterface = ftpConfigurationInterface;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(FtpConfigurationData.SERVER, this.ftpConfigurationInterface.getServer());
        hashMap.put(FtpConfigurationData.USERNAME, this.ftpConfigurationInterface.getUserName());
        hashMap.put(FtpConfigurationData.PASSWORD, this.ftpConfigurationInterface.getPassword());
        hashMap.put(FtpConfigurationData.PATH, this.ftpConfigurationInterface.getPath());
        return hashMap;
        }
    

        public virtual Object getKey()
        {
        return FtpConfigurationData.NAME;
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList vector = new BasicArrayListD();
        vector.add(this.ftpConfigurationInterface.getServer());
        vector.add(this.ftpConfigurationInterface.getUserName());
        vector.add(this.ftpConfigurationInterface.getPassword());
        vector.add(this.ftpConfigurationInterface.getPath());
        return vector;
        }
    }
}

