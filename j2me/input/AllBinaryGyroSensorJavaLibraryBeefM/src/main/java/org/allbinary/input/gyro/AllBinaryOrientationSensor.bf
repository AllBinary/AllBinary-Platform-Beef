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

    public class AllBinaryOrientationSensor : AllBinarySensor
    {
        public float[] sensorDataFloatArray;
        public CompleteMotionGestureInputEventListenerInterface listener;
        public static AllBinaryOrientationSensor NULL_ALLBINARY_ORIENTATION_SENSOR;

        static this()
        {
            AllBinaryOrientationSensor.NULL_ALLBINARY_ORIENTATION_SENSOR = new AllBinaryOrientationSensor();
        }

        public void jfields_AllBinaryOrientationSensor()
        {
            this.sensorDataFloatArray = PrimitiveFloatUtil.getArrayInstance();
            this.listener = NoCompleteMotionGestureInputEventListener.getInstance();
        }
    

        public virtual void setCompleteMotionGestureInputEventListener(CompleteMotionGestureInputEventListenerInterface completeMotionGestureInputEventListenerInterface)
        {
        this.listener = completeMotionGestureInputEventListenerInterface;
        }
    

        public this()
        {
            this.jfields_AllBinaryOrientationSensor();
        }
    

        public virtual Orientation getOrientation()
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    }
}

