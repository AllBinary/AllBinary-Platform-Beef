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

    public class MineLayerCircularStaticPool
    {
        public static WeaponLayerCircularPool WEAPON_LAYER_CIRCULAR_STATIC_POOL;

        static this()
        {
            MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL = new WeaponLayerCircularPool();
        }

        public this()
        {
        }
    

        public static void init(ViewPositionFactoryInterface viewPositionFactoryInterface)
        {
        MineCountedPickedUpLayerInterfaceFactory.init();
        MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL.initAllBinaryLayerCircularPool(new MineLayerFactory(viewPositionFactoryInterface), 20);
        }
    

        public static WeaponLayerCircularPool getInstance()
        {
        return MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL;
        }
    }
}

