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

    public class LockableFeatureFactory
    {
        public BasicArrayList list;
        public static LockableFeatureFactory instance;

        static this()
        {
            LockableFeatureFactory.instance = new LockableFeatureFactory();
        }

        public this()
        {
            this.jfields_LockableFeatureFactory();
        }

        public void jfields_LockableFeatureFactory()
        {
            this.list = new BasicArrayListD();
        }
    

        public static LockableFeatureFactory getInstance()
        {
        return LockableFeatureFactory.instance;
        }
    

        public virtual BasicArrayList getList()
        {
        return this.list;
        }
    }
}

