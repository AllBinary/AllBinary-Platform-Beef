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

    public class MineCountedPickedUpLayerInterfaceFactory : CountedPickedUpLayerInterfaceFactory
    {
        public WeaponLayerCircularPool weaponLayerCircularStaticPool;
        public WeaponProperties weaponProperties;
        public SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        public static PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface;

        static this()
        {
            MineCountedPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface = CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY;
        }

        public void jfields_MineCountedPickedUpLayerInterfaceFactory()
        {
            this.weaponLayerCircularStaticPool = MineLayerCircularStaticPool.getInstance();
            this.weaponProperties = new WeaponProperties(-1L, -1L, 0, 8000, ((int16)(10)));
            this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        }
    

        public static void init()
        {
        MineCountedPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface = new MineCountedPickedUpLayerInterfaceFactory();
        }
    

        public this() : base(PickedUpLayerTypeFactory.getInstance().MINE, IconLayerFactory.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(MineWeaponResources.getInstance().DROP_ICON_RESOURCE).getInstance(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(MineWeaponResources.getInstance().DROP_RESOURCE).getInstance(0))
        {
            this.jfields_MineCountedPickedUpLayerInterfaceFactory();
        
        }
    

        public static PickedUpLayerInterfaceFactoryInterface getInstance()
        {
        return MineCountedPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface;
        }
    

        public override int32 getTotal()
        {
        return 3;
        }
    

        public override AllBinaryLayer getNextInstance(ABHashtable hashtable, int32 x, int32 y, int32 z)
        {
        AllBinaryLayer sourceLayerInterface = ((AllBinaryLayer)(Object)(hashtable.get(((Object)(this.smallIntegerSingletonFactory.getAt(0))))));
        Object angle = ((Object)(hashtable.get(((Object)(this.smallIntegerSingletonFactory.getAt(1))))));
        ScoreableInterface scoreableInterface = ((ScoreableInterface)(Object)(sourceLayerInterface));
        return this.weaponLayerCircularStaticPool.getInstanceWeaponLayer(sourceLayerInterface, x, y, z, JR.intValue(angle), 0, this.weaponProperties, scoreableInterface);
        }
    }
}

