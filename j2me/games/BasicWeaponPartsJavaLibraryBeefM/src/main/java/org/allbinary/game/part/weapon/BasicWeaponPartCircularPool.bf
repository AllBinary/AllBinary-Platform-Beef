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

    public class BasicWeaponPartCircularPool
    {
        public BasicWeaponPart basicWeaponPart;
        public static BasicWeaponPartCircularPool NULL_BASIC_WEAPON_PART_CIRCULAR_POOL;

        static this()
        {
            BasicWeaponPartCircularPool.NULL_BASIC_WEAPON_PART_CIRCULAR_POOL = new BasicWeaponPartCircularPool();
        }

        public this()
        {
            this.jfields_BasicWeaponPartCircularPool();
        }

        public void jfields_BasicWeaponPartCircularPool()
        {
            this.basicWeaponPart = BasicWeaponPart.NULL_BASIC_WEAPON_PART;
        }
    

        public virtual void init(BasicWeaponPartFactoryInterface basicWeaponPartFactoryInterface)
        {
        this.basicWeaponPart = basicWeaponPartFactoryInterface.getInstance();
        }
    

        public virtual BasicWeaponPart getInstance(AllBinaryLayer sourceLayerInterface, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface, RelativeRelationship relativeRelationship)
        {
        this.basicWeaponPart.init(sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        return this.basicWeaponPart;
        }
    }
}

