// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class CharacterFrictionProperties : FrictionProperties
    {
        public int32 WATER_FRICTION_NOMINATOR;
        public int32 AIR_FRICTION_NOMINATOR;
        public int32 COLLISION_FRICTION_NOMINATOR;
    

        public this(int32 airFriction, int32 waterFriction, int32 collisionFriction)
        {
        this.AIR_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - airFriction;
        this.COLLISION_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - collisionFriction;
        this.WATER_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() - waterFriction;
        }
    

        public virtual int32 getWATER_FRICTION_NOMINATOR()
        {
        return this.WATER_FRICTION_NOMINATOR;
        }
    

        public virtual int32 getAIR_FRICTION_NOMINATOR()
        {
        return this.AIR_FRICTION_NOMINATOR;
        }
    

        public virtual int32 getCOLLISION_FRICTION_NOMINATOR()
        {
        return this.COLLISION_FRICTION_NOMINATOR;
        }
    }
}

