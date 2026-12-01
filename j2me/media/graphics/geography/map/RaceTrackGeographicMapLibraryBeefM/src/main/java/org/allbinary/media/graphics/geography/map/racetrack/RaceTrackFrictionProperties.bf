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

    public class RaceTrackFrictionProperties
    {
        public int32 ROAD_FRICTION_NOMINATOR;
        public int32 GROUND_FRICTION_NOMINATOR;
    

        public this(int32 roadFriction, int32 groundFriction)
        {
        this.ROAD_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - roadFriction;
        this.GROUND_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - groundFriction;
        }
    

        public virtual int32 getRoadFrictionNominator()
        {
        return this.ROAD_FRICTION_NOMINATOR;
        }
    

        public virtual int32 getGroundFrictionNominator()
        {
        return this.GROUND_FRICTION_NOMINATOR;
        }
    }
}

