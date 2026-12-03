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

    public class CollidableVehicleBehavior : CollidableDestroyableDamageableBehavior
    {
        public int64 totalImpactVelocity;
        public int64 halfImpactVelocityX;
        public int64 halfImpactVelocityY;

        public void jfields_CollidableVehicleBehavior()
        {
            this.totalImpactVelocity = 0;
        }
    

        public this(bool collidable) : base(collidable)
        {
            this.jfields_CollidableVehicleBehavior();
        
        }
    

        public override void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
        {
        CollisionTypeFactory collisionTypeFactory = CollisionTypeFactory.getInstance();
        CollisionType collisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer);
        if (JR.same(collisionType, collisionTypeFactory.PICKUP))
        {
            CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = (((CollidableDestroyableDamageableLayer)(Object)(ownerLayer)));
            collidableDestroyableDamageableLayer.getPickupBehavior().doPickupLayer(((PickedUpLayerInterface)(Object)(collidableInterfaceCompositeInterface)));
        }
        else if (JR.same(collisionType, collisionTypeFactory.COLLISION))
        {
            base.collide(ownerLayer, collidableInterfaceCompositeInterface);
        }
        else
        {
            this.collideVehicle(ownerLayer, ((VehiclePropertiesCompositeInterface)(Object)(collidableInterfaceCompositeInterface)));
        }
        }
    

        public override void collideInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
        {
        ForcedLogUtil.log("Don't Use Interface Version It Is Slower", this);
        }
    

        public virtual void collideVehicle(CollidableCompositeLayer ownerLayer, VehiclePropertiesCompositeInterface vehiclePropertiesCompositeInterface)
        {
        VehiclePropertiesCompositeInterface ownerVehicleLayerInterface = (((VehiclePropertiesCompositeInterface)(Object)(ownerLayer)));
        VehicleProperties ownerVehicleProperties = ownerVehicleLayerInterface.getVehicleProperties();
        VehicleProperties vehicleProperties = vehiclePropertiesCompositeInterface.getVehicleProperties();
        int64 impactVelocityX = ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled() - vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().getUnscaled();
        int64 impactVelocityY = ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled() - vehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().getUnscaled();
        if (impactVelocityX != 0L)
        {
            this.halfImpactVelocityX = (impactVelocityX >> 1);
            ownerVehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityX);
            vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityX);
        }
        else
        {
        }
        if (impactVelocityY != 0L)
        {
            this.halfImpactVelocityY = (impactVelocityY >> 1);
            ownerVehicleProperties.getVelocityProperties().getVelocityYBasicDecimalP().addlong(this.halfImpactVelocityY);
            vehicleProperties.getVelocityProperties().getVelocityXBasicDecimalP().addlong(this.halfImpactVelocityY);
        }
        else
        {
        }
        this.collideFriction(ownerVehicleLayerInterface);
        this.collideFriction(vehiclePropertiesCompositeInterface);
        this.totalImpactVelocity = impactVelocityX + impactVelocityY;
        }
    

        public void collideFriction(VehiclePropertiesCompositeInterface vehiclePropertiesCompositeInterface)
        {
        VehicleFrictionProperties vehicleFrictionProperties = vehiclePropertiesCompositeInterface.getVehicleProperties().getVehicleFrictionProperties();
        vehiclePropertiesCompositeInterface.getVehicleProperties().getVehicleFrictionProperties().friction(vehiclePropertiesCompositeInterface.getVehicleProperties().getVelocityProperties(), vehicleFrictionProperties.getCrashFrictionNominator());
        }
    }
}

