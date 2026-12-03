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

    public class MineLayer : SimpleWeaponLayer
    {
        public ViewPositionEventHandler viewPositionEventHandler;
        public const String NAME = "MineLayer";

        public void jfields_MineLayer()
        {
            this.viewPositionEventHandler = ViewPositionEventHandler.getInstance();
        }
    

        public this(ViewPositionBase viewPosition) : base(MineLayer.NAME, RemoteInfo.REMOTE_INFO, -1, NoMovementFactory.getInstance().getMovmentInstance(), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(MineWeaponResources.getInstance().RESOURCE).getInstance(0), SimpleWeaponLayer.createDestroyed(), new Rectangle(PointFactory.getInstance().ZERO_ZERO, 10, 10), viewPosition)
        {
            this.jfields_MineLayer();
        
        }
    

        public override void initXYZ(int32 x, int32 y, int32 z)
        {
        this.setPosition(x + 5, y + 5, z);
        this.viewPositionEventHandler.addListener(((AllBinaryLayer)(Object)(this)));
        SecondaryPlayerQueueFactory.getInstance().add(DropWeaponSound.getInstance());
        }
    

        public override void damage(int32 damage, int32 damageType)
        {
        this.totalDamage = this.getInitDamage() + 1;
        }
    

        public override int32 getDamage(int32 damageType)
        {
        base.getDamage(damageType);
        return this.getInitDamage();
        }
    

        public override void setDestroyed(bool destroyed)
        {
        base.setDestroyed(destroyed);
        if (this.isDestroyed())
        {
            this.viewPositionEventHandler.removeListener(this);
        }
        }
    }
}

