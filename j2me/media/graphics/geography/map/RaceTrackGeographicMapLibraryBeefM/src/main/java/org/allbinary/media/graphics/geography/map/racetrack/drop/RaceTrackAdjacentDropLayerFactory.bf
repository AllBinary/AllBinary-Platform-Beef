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

    public class RaceTrackAdjacentDropLayerFactory
    {
        public BasicArrayList list;
        public BasicArrayListUtil basicArrayListUtil;
        public static RaceTrackAdjacentDropLayerFactory DROP_LAYER_FACTORY;

        static this()
        {
            RaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY = new RaceTrackAdjacentDropLayerFactory();
        }

        public void jfields_RaceTrackAdjacentDropLayerFactory()
        {
            this.list = new BasicArrayListD();
            this.basicArrayListUtil = BasicArrayListUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_RaceTrackAdjacentDropLayerFactory();
        }
    

        public virtual void clear()
        {
        this.list.clear();
        }
    

        public static RaceTrackAdjacentDropLayerFactory getInstance()
        {
        return RaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY;
        }
    

        public virtual int32 getSize()
        {
        return this.list.size();
        }
    

        public virtual LayerInterfaceFactoryInterface getRandomInstance()
        {
        return ((LayerInterfaceFactoryInterface)(Object)(this.basicArrayListUtil.getRandom(this.list)));
        }
    

        public virtual void add(LayerInterfaceFactoryInterface layerInterfaceFactoryInterface)
        {
        this.list.add(layerInterfaceFactoryInterface);
        }
    }
}

