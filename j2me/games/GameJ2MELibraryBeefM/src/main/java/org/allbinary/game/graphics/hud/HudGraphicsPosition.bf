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

    public class HudGraphicsPosition
    {
        public int32 anchor;
        public GPoint point;
        public static HudGraphicsPosition NULL_HUD_GRAPHICS_POSITION;

        static this()
        {
            HudGraphicsPosition.NULL_HUD_GRAPHICS_POSITION = new HudGraphicsPosition(PointFactory.getInstance().ZERO_ZERO, 9);
        }

        public void jfields_HudGraphicsPosition()
        {
            this.point = PointFactory.getInstance().ZERO_ZERO;
        }
    

        public this(GPoint point, int32 anchor)
        {
            this.jfields_HudGraphicsPosition();
        this.setAnchor(anchor);
        this.setPoint(point);
        }
    

        public virtual int32 getAnchor()
        {
        return this.anchor;
        }
    

        public void setAnchor(int32 anchor)
        {
        this.anchor = anchor;
        }
    

        public virtual GPoint getPoint()
        {
        return this.point;
        }
    

        public virtual void setPoint(GPoint point)
        {
        this.point = point;
        }
    }
}

