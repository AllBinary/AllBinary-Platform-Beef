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

    public class PickupBehavior : PickupBehaviorInterface
    {
        public LogUtil logUtil;
        public int32 countedIndex;
        public CollidableCompositeLayer ownerLayerInterface;
        public static Object NULL_PICKUP_BEHAVIOR;

        static this()
        {
            PickupBehavior.NULL_PICKUP_BEHAVIOR = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_PickupBehavior()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static PickupBehavior getNullInstance()
        {
        if (JR.same(PickupBehavior.NULL_PICKUP_BEHAVIOR, NullUtil.getInstance().NULL_OBJECT))
        {
            PickupBehavior.NULL_PICKUP_BEHAVIOR = new PickupBehavior(CollidableCompositeLayer.getNullInstance(), 0);
        }
        return ((PickupBehavior)(Object)(PickupBehavior.NULL_PICKUP_BEHAVIOR));
        }
    

        public this(CollidableCompositeLayer ownerLayerInterface, int32 countedIndex)
        {
            this.jfields_PickupBehavior();
        this.ownerLayerInterface = ownerLayerInterface;
        this.countedIndex = countedIndex;
        }
    

        public virtual void doPickup(PickupProcessorInterface pickupProcessorInterface)
        {
        {
            HealthInterfaceCompositeInterface healthInterfaceCompositeInterface = ((HealthInterfaceCompositeInterface)(Object)(this.ownerLayerInterface));
            if (healthInterfaceCompositeInterface.getHealthInterface().isAlive())
            {
                pickupProcessorInterface.process(this.ownerLayerInterface);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "doPickup", e);
        }
        }
    

        public virtual void doPickupLayer(PickedUpLayerInterface pickupLayerInterface)
        {
        {
            PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface = pickupLayerInterface.getPickedUpLayerInterfaceFactoryInterface();
            PickedUpLayerType pickedUpLayerType = pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType();
            PickedUpLayerTypeFactory pickedUpLayerTypeFactory = PickedUpLayerTypeFactory.getInstance();
            if ((((JR.same(pickedUpLayerType, pickedUpLayerTypeFactory.BEAM)) || (JR.same(pickedUpLayerType, pickedUpLayerTypeFactory.MINE))) || (JR.same(pickedUpLayerType, pickedUpLayerTypeFactory.PROJECTILE))) || (JR.same(pickedUpLayerType, pickedUpLayerTypeFactory.ENHANCEMENT)))
            {
                this.add(((CountedPickedUpLayerInterfaceFactoryInterface)(Object)(pickedUpLayerInterfaceFactoryInterface)));
            }
            else if (JR.same(pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType(), pickedUpLayerTypeFactory.PART))
            {
                CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(Object)(this.ownerLayerInterface));
                collidableDestroyableDamageableLayer.addPart(pickedUpLayerInterfaceFactoryInterface);
            }
            else if (JR.same(pickedUpLayerType, pickedUpLayerTypeFactory.NONE))
            {
            }
            else
            {
                PickupProcessorInterface pickupProcessorInterface = ((PickupProcessorInterface)(Object)(pickedUpLayerInterfaceFactoryInterface));
                this.doPickup(pickupProcessorInterface);
            }
            pickupLayerInterface.setPickedUp();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, "doPickup", e);
        }
        }
    

        public virtual void add(CountedPickedUpLayerInterfaceFactoryInterface countedPickedUpLayerInterfaceFactoryInterface)
        {
        int32 partIndex = countedPickedUpLayerInterfaceFactoryInterface.getId() + this.countedIndex;
        this.addAt(countedPickedUpLayerInterfaceFactoryInterface, partIndex);
        }
    

        public virtual void addAt(CountedPickedUpLayerInterfaceFactoryInterface countedPickedUpLayerInterfaceFactoryInterface, int32 partIndex)
        {
        CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(Object)(this.ownerLayerInterface));
        CountedLayerInterfaceFactoryPart countedLayerInterfaceFactory = ((CountedLayerInterfaceFactoryPart)(Object)(collidableDestroyableDamageableLayer.getPartInterfaceArray()[partIndex]));
        countedLayerInterfaceFactory.setTotal(countedLayerInterfaceFactory.getTotal() + countedPickedUpLayerInterfaceFactoryInterface.getTotal());
        }
    

        public virtual CountedLayerInterfaceFactoryPart getFirstAvailableCountedLayerInterfaceFactory(PickedUpLayerType[] pickedUpLayerTypeArray)
        {
        CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(Object)(this.ownerLayerInterface));
        PartInterface[] partInterfaceArray = collidableDestroyableDamageableLayer.getPartInterfaceArray();
        int32 size = ((int32)partInterfaceArray.Count);
        CountedLayerInterfaceFactoryPart nextCountedLayerInterfaceFactory = null;
        CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory = null;
        for (int32 index = this.countedIndex; index < size; index++)
        {
            nextCountedLayerInterfaceFactory = ((CountedLayerInterfaceFactoryPart)(Object)(collidableDestroyableDamageableLayer.getPartInterfaceArray()[index]));
            countedPickedUpLayerInterfaceFactory = nextCountedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory();
            for (int32 index2 = ((int32)pickedUpLayerTypeArray.Count); (--index2) >= 0; )
            {
                if (JR.same(countedPickedUpLayerInterfaceFactory.getPickedUpLayerType(), pickedUpLayerTypeArray[index2]))
                {
                    if (nextCountedLayerInterfaceFactory.getTotal() > 0)
                    {
                        return nextCountedLayerInterfaceFactory;
                    }
                }
            }
        }
        return CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY;
        }
    

        public virtual CountedLayerInterfaceFactoryPart getCountedLayerInterfaceFactoryForSlot(int32 slotIndex)
        {
        int32 currentSlot = 0;
        CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(Object)(this.ownerLayerInterface));
        PartInterface[] partInterfaceArray = collidableDestroyableDamageableLayer.getPartInterfaceArray();
        int32 size = ((int32)partInterfaceArray.Count);
        CountedLayerInterfaceFactoryPart nextCountedLayerInterfaceFactory = null;
        for (int32 index = this.countedIndex; index < size; index++)
        {
            nextCountedLayerInterfaceFactory = ((CountedLayerInterfaceFactoryPart)(Object)(collidableDestroyableDamageableLayer.getPartInterfaceArray()[index]));
            if (nextCountedLayerInterfaceFactory.getTotal() > 0)
            {
                if (currentSlot == slotIndex)
                {
                    return nextCountedLayerInterfaceFactory;
                }
                else
                {
                    currentSlot++;
                }
            }
        }
        return CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY;
        }
    

        public virtual int32 getCountedIndex()
        {
        return this.countedIndex;
        }
    }
}

