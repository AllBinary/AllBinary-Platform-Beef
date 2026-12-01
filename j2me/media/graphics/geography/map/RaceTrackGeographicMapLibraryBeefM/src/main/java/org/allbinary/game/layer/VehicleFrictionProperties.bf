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

    public class VehicleFrictionProperties : FrictionProperties
    {
        public int32 TIRE_FRICTION_NOMINATOR;
        public int32 BRAKE_FRICTION_NOMINATOR;
        public int32 AIR_FRICTION_NOMINATOR;
        public int32 CRASH_FRICTION_NOMINATOR;
    

        public this(int32 tireFriction, int32 brakeFriction, int32 airFriction, int32 crashFriction)
        {
        this.TIRE_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - tireFriction;
        this.BRAKE_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - brakeFriction;
        this.AIR_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - airFriction;
        this.CRASH_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - crashFriction;
        }
    

        public virtual int32 getTireFrictionNominator()
        {
        return this.TIRE_FRICTION_NOMINATOR;
        }
    

        public virtual int32 getBrakeFrictionNominator()
        {
        return this.BRAKE_FRICTION_NOMINATOR;
        }
    

        public virtual int32 getAirFrictionNominator()
        {
        return this.AIR_FRICTION_NOMINATOR;
        }
    

        public virtual int32 getCrashFrictionNominator()
        {
        return this.CRASH_FRICTION_NOMINATOR;
        }
    }
}

