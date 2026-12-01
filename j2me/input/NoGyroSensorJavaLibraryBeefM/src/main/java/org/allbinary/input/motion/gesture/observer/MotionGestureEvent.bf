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

    public class MotionGestureEvent : AllBinaryEventObject
    {
        public MotionGestureInput motionGesture;
        public int32 id;
        public GPoint previousPoint;
        public GPoint currentPoint;
        public CommonLabels commonLabels;
        public const String PREVIOUS = " Previous: ";
        public const String HASHCODE = " hashcode: ";

        public void jfields_MotionGestureEvent()
        {
            this.motionGesture = TouchMotionGestureFactory.getInstance().NO_MOTION;
            this.previousPoint = PointFactory.getInstance().ZERO_ZERO;
            this.currentPoint = PointFactory.getInstance().ZERO_ZERO;
            this.commonLabels = CommonLabels.getInstance();
        }
    

        public this(Object source, int32 id, MotionGestureInput motionGesture) : base(source)
        {
            this.jfields_MotionGestureEvent();
        
        this.id = id;
        this.setMotionGesture(motionGesture);
        }
    

        public virtual MotionGestureInput getMotionGesture()
        {
        return this.motionGesture;
        }
    

        public virtual void setMotionGesture(MotionGestureInput motionGesture)
        {
        this.motionGesture = motionGesture;
        }
    

        public virtual GPoint getPreviousPoint()
        {
        return this.previousPoint;
        }
    

        public virtual void setPreviousPoint(GPoint previousPoint)
        {
        this.previousPoint = previousPoint;
        }
    

        public virtual GPoint getCurrentPoint()
        {
        return this.currentPoint;
        }
    

        public virtual void setCurrentPoint(GPoint currentPoint)
        {
        this.currentPoint = currentPoint;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        StringUtil stringUtil = StringUtil.getInstance();
        stringBuffer.append_(stringUtil.toString(this.motionGesture));
        stringBuffer.append_(this.commonLabels.CURRENT);
        stringBuffer.append_(stringUtil.toString(this.currentPoint));
        stringBuffer.append_(MotionGestureEvent.PREVIOUS);
        stringBuffer.append_(stringUtil.toString(this.previousPoint));
        stringBuffer.append_(MotionGestureEvent.HASHCODE);
        stringBuffer.appendint(TsUtil.getInstance().hashCode(this));
        return JR.toString(stringBuffer);
        }
    

        public virtual int32 getId()
        {
        return this.id;
        }
    }
}

