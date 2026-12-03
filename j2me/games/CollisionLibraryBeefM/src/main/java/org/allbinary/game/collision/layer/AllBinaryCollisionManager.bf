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

    public class AllBinaryCollisionManager
    {
        public static AllBinaryCollisionManager allBinaryCollisionManager;

        static this()
        {
            AllBinaryCollisionManager.allBinaryCollisionManager = new AllBinaryCollisionManager();
        }
    

        public this()
        {
        }
    

        public static AllBinaryCollisionManager getInstance()
        {
        return AllBinaryCollisionManager.allBinaryCollisionManager;
        }
    

        public virtual void process(LayerManager layerManager, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface, int32 startIndex)
        {
        int32 size = layerManager.getSize();
        for (int32 index = startIndex + 1; index < size; index++)
        {
            CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface2 = ((CollidableInterfaceCompositeInterface)(Object)(layerManager.getLayerAt(index)));
            this.collide(layerManager, collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2);
        }
        }
    

        public void collide(LayerManager layerManager, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface2)
        {
        CollidableBaseBehavior collidableBase2 = collidableInterfaceCompositeInterface2.getCollidableInferface();
        CollidableBaseBehavior collidableBase = collidableInterfaceCompositeInterface.getCollidableInferface();
        if (collidableBase2.isCollidable(((CollidableCompositeLayer)(Object)(collidableInterfaceCompositeInterface))))
        {
            if (collidableBase.isCollisionInterface(((CollidableCompositeLayer)(Object)(collidableInterfaceCompositeInterface)), collidableInterfaceCompositeInterface2))
            {
                collidableBase.collideInterface(((CollidableCompositeLayer)(Object)(collidableInterfaceCompositeInterface)), collidableInterfaceCompositeInterface2);
                collidableBase2.collideInterface(((CollidableCompositeLayer)(Object)(collidableInterfaceCompositeInterface)), collidableInterfaceCompositeInterface);
            }
        }
        }
    }
}

