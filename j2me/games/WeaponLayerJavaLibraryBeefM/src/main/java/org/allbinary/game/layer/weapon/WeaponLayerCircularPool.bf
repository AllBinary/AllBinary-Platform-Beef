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

    public class WeaponLayerCircularPool : AllBinaryLayerCircularPool
    {
    

        public this()
        {
        }
    

        public virtual WeaponLayer getInstanceWeaponLayer(AllBinaryLayer sourceLayerInterface, int32 x, int32 y, int32 z, int32 angle, int32 otherAngle, WeaponProperties weaponProperties, ScoreableInterface scoreable)
        {
        WeaponLayer weaponLayer = ((WeaponLayer)(Object)(base.getNextInstance()));
        weaponLayer.initXYZ(x, y, z);
        weaponLayer.init(sourceLayerInterface, angle, otherAngle, weaponProperties, scoreable);
        return weaponLayer;
        }
    }
}

