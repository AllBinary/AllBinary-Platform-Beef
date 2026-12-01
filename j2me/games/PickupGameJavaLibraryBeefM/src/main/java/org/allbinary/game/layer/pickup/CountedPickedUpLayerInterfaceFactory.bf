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

    public class CountedPickedUpLayerInterfaceFactory : PickedUpLayerInterfaceFactory, CountedPickedUpLayerInterfaceFactoryInterface
    {
        public int32 id;
        public static CountedPickedUpLayerInterfaceFactory NULL_COUNTED_PICKUP_LAYER_FACTORY;

        static this()
        {
            CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY = new CountedPickedUpLayerInterfaceFactory(PickedUpLayerTypeFactory.getInstance().NONE, IconLayer.NULL_ICON_LAYER, NullAnimationFactory.getFactoryInstance().getInstance(0));
        }
    

        public this(PickedUpLayerType pickeUpLayerType, IconLayer iconLayer, Animation animationInterface) : base(pickeUpLayerType, iconLayer, animationInterface)
        {
        
        BasicArrayList list = CountedPickedUpLayerInterfaceFactoryPool.getInstance().getList();
        this.id = list.size();
        list.add(this);
        }
    

        public virtual AllBinaryLayer getNextInstance(ABHashtable hashtable, int32 x, int32 y, int32 z)
        {
        { JR.Throw(new JException(CommonStrings.getInstance().NOT_IMPLEMENTED)); return default; }
        }
    

        public virtual int32 getTotal()
        {
        return -1;
        }
    

        public virtual int32 getId()
        {
        return this.id;
        }
    }
}

