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

    public class DropLayerFactory
    {
        public BasicArrayList list;
        public BasicArrayListUtil basicArrayListUtil;
        public static DropLayerFactory DROP_LAYER_FACTORY;

        static this()
        {
            DropLayerFactory.DROP_LAYER_FACTORY = new DropLayerFactory();
        }

        public void jfields_DropLayerFactory()
        {
            this.list = new BasicArrayListD();
            this.basicArrayListUtil = BasicArrayListUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_DropLayerFactory();
        }
    

        public virtual void clear()
        {
        this.list.clear();
        }
    

        public static DropLayerFactory getInstance()
        {
        return DropLayerFactory.DROP_LAYER_FACTORY;
        }
    

        public virtual int32 getSize()
        {
        return this.list.size();
        }
    

        public virtual PickedUpLayerInterfaceFactoryInterface getRandomInstance()
        {
        return ((PickedUpLayerInterfaceFactoryInterface)(Object)(this.basicArrayListUtil.getRandom(this.list)));
        }
    

        public virtual void add(PickedUpLayerInterfaceFactoryInterface layerInterfaceFactoryInterface)
        {
        this.list.add(layerInterfaceFactoryInterface);
        }
    

        public virtual BasicArrayList getList()
        {
        return this.list;
        }
    }
}

