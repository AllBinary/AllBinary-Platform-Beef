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

    public class ArcedMultiBeamWeaponPart : BasicWeaponPart
    {
        public WeaponLayerCircularPool weaponLayerCircularStaticPool;
        public int32 total;
        public int32 TOTAL_ANGLE;

        public void jfields_ArcedMultiBeamWeaponPart()
        {
            this.TOTAL_ANGLE = ((int32)(AngleFactory.getInstance().TOTAL_ANGLE));
        }
    

        public this(Animation animationInterface, AllBinaryLayer sourceLayerInterface, WeaponLayerCircularPool weaponLayerCircularStaticPool, int32 total, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface, RelativeRelationship relativeRelationship) : base(animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
        {
            this.jfields_ArcedMultiBeamWeaponPart();
        
        this.total = total;
        this.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool;
        }
    

        public override void processScore(AllBinaryLayerManager allbinaryLayerManager, int16 angle, int16 otherAngle, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface)
        {
        int16 increment = ((int16)(((this.total - 1) / this.TOTAL_ANGLE)));
        int16 minAngle = ((int16)((angle - ((increment * this.total) >> 1))));
        int32 next = 0;
        WeaponLayer weaponLayer = null;
        for (int32 index = 0; index < this.total; index++)
        {
            weaponLayer = this.weaponLayerCircularStaticPool.getInstanceWeaponLayer(this.getOwnerLayerInterface(), this.relativeRelationship.getX(), this.relativeRelationship.getY(), 0, (minAngle + increment), ((int32)(otherAngle)), weaponProperties, scoreableInterface);
            allbinaryLayerManager.append_(weaponLayer);
            next += increment;
        }
        }
    }
}

