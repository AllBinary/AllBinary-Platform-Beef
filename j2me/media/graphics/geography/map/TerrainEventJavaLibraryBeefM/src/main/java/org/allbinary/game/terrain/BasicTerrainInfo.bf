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

    public class BasicTerrainInfo
    {
        public Angle angle;
        public static BasicTerrainInfo NULL_BASIC_TERRAIN_INFO;

        static this()
        {
            BasicTerrainInfo.NULL_BASIC_TERRAIN_INFO = new BasicTerrainInfo(AngleFactory.getInstance().NOT_ANGLE);
        }
    

        public this(Angle angle)
        {
        this.angle = angle;
        }
    

        public virtual Angle getAngle()
        {
        return this.angle;
        }
    

        public virtual void setAngle(Angle angle)
        {
        this.angle = angle;
        }
    }
}

