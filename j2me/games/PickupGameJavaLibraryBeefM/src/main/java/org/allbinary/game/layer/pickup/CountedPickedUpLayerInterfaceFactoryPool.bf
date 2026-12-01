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

    public class CountedPickedUpLayerInterfaceFactoryPool
    {
        public BasicArrayList list;
        public static CountedPickedUpLayerInterfaceFactoryPool SINGLETON;

        static this()
        {
            CountedPickedUpLayerInterfaceFactoryPool.SINGLETON = new CountedPickedUpLayerInterfaceFactoryPool();
        }
    

        public this()
        {
        this.list = new BasicArrayListD();
        }
    

        public virtual BasicArrayList getList()
        {
        return this.list;
        }
    

        public static CountedPickedUpLayerInterfaceFactoryPool getInstance()
        {
        return CountedPickedUpLayerInterfaceFactoryPool.SINGLETON;
        }
    

        public static void init()
        {
        CountedPickedUpLayerInterfaceFactoryPool.SINGLETON = new CountedPickedUpLayerInterfaceFactoryPool();
        }
    }
}

