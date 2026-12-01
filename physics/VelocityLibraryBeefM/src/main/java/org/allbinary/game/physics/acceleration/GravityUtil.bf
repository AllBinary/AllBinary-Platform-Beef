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

    public class GravityUtil
    {
        public int32 GAME_GRAVITY_VELOCITY;
        public int32 MAX_GAME_VELOCITY;
        public static GravityUtil instance;

        static this()
        {
            GravityUtil.instance = new GravityUtil();
        }

        public this()
        {
            this.jfields_GravityUtil();
        }

        public void jfields_GravityUtil()
        {
            this.GAME_GRAVITY_VELOCITY = 1800;
            this.MAX_GAME_VELOCITY = 18000;
        }
    

        public static GravityUtil getInstance()
        {
        return GravityUtil.instance;
        }
    

        public void process(BasicVelocityProperties velocityProperties, int32 customGravity)
        {
        velocityProperties.getVelocityYBasicDecimalP().addint(customGravity);
        }
    }
}

