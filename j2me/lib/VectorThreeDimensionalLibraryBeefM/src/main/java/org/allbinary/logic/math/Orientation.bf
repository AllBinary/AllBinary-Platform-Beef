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

    public class Orientation
    {
        public BasicDecimal yaw;
        public BasicDecimal pitch;
        public BasicDecimal roll;
        public static Orientation NONE;
        public static Orientation SINGLETON;

        static this()
        {
            Orientation.NONE = new Orientation(0, 0, 0);
            Orientation.SINGLETON = new Orientation(0, 0, 0);
        }

        public void jfields_Orientation()
        {
            this.yaw = new BasicDecimal(0);
            this.pitch = new BasicDecimal(0);
            this.roll = new BasicDecimal(0);
        }
    

        public static Orientation getInstance(int32 yaw, int32 pitch, int32 roll)
        {
        Orientation.SINGLETON.yaw.setint(yaw);
        Orientation.SINGLETON.pitch.setint(pitch);
        Orientation.SINGLETON.roll.setint(roll);
        return Orientation.SINGLETON;
        }
    

        public this(int32 yaw, int32 pitch, int32 roll)
        {
            this.jfields_Orientation();
        this.yaw.setint(yaw);
        this.pitch.setint(pitch);
        this.roll.setint(roll);
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Y: ");
        stringBuffer.append_(JR.toString(this.yaw));
        stringBuffer.append_(" P: ");
        stringBuffer.append_(JR.toString(this.pitch));
        stringBuffer.append_(" R: ");
        stringBuffer.append_(JR.toString(this.roll));
        return JR.toString(stringBuffer);
        }
    }
}

