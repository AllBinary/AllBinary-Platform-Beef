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

    public class ContextConfigurationTableMapping : TableMappingInterface
    {
        public ContextConfigurationInterface contextConfigurationInterface;
    

        public this(ContextConfigurationInterface contextConfigurationInterface)
        {
        this.contextConfigurationInterface = contextConfigurationInterface;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        return hashMap;
        }
    

        public virtual Object getKey()
        {
        return ContextConfigurationData.getInstance().NAME;
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList vector = new BasicArrayListD();
        return vector;
        }
    }
}

