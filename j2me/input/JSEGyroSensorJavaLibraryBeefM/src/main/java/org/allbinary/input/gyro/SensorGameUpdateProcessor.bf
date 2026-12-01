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

    public class SensorGameUpdateProcessor
    {
        public AllBinarySensor inputSensor;

        public this()
        {
        }
    

        public virtual void setInputSensor(AllBinarySensor inputSensor)
        {
        this.inputSensor = inputSensor;
        }
    

        public virtual AllBinarySensor getInputSensor()
        {
        return this.inputSensor;
        }
    

        public virtual void process(Object anyType)
        {
        }
    

        public virtual void sendNotifications(Object anyType)
        {
        }
    

        public virtual bool isAnySensor()
        {
        if (JR.same(this.inputSensor, NoAllBinarySensor.getInstance()))
        {
            return false;
        }
        else
        {
            return true;
        }
        }
    

        public virtual void setNoSensors()
        {
        GyroSensorFactory.getInstance().setCompleteMotionGestureInputEventListener(NoCompleteMotionGestureInputEventListener.getInstance());
        AccelerometerSensorFactory.getInstance().setCompleteMotionGestureInputEventListener(NoCompleteMotionGestureInputEventListener.getInstance());
        this.setInputSensor(NoAllBinarySensor.getInstance());
        }
    }
}

