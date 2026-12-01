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

    public class AngleInfo
    {
        public AngleIncrementInfo angleIncrementInfo;
        public int16 angle;
        public FrameUtil frameUtil;
        public const String ANGLE = "Angle: ";

        public void jfields_AngleInfo()
        {
            this.angle = 0;
            this.frameUtil = FrameUtil.getInstance();
        }
    

        public static AngleInfo getInstance(int16 angleIncrement)
        {
        return new AngleInfo(AngleIncrementInfoFactory.getInstance().getAt(angleIncrement));
        }
    

        public this(AngleIncrementInfo angleIncrementInfo)
        {
            this.jfields_AngleInfo();
        this.angleIncrementInfo = angleIncrementInfo;
        }
    

        public virtual void adjustAngle(int32 frame)
        {
        int32 newAngle = (this.angleIncrementInfo.getAngleIncrement() * frame) - 90;
        this.setAngle(((int16)(this.frameUtil.adjustAngleToFrameAngle(newAngle))));
        }
    

        public virtual int16 getAngle()
        {
        return this.angle;
        }
    

        public virtual void setAngle(int16 angle)
        {
        this.angle = angle;
        }
    

        public virtual AngleIncrementInfo getAngleIncrementInfo()
        {
        return this.angleIncrementInfo;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(AngleInfo.ANGLE);
        stringBuffer.appendshort(this.angle);
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_(StringUtil.getInstance().toString(this.getAngleIncrementInfo()));
        return JR.toString(stringBuffer);
        }
    }
}

