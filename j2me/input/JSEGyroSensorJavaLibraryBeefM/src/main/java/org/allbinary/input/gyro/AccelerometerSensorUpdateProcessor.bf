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

    public class AccelerometerSensorUpdateProcessor : Processor
    {

        public this()
        {
        }
    

        public override void process()
        {
        SensorFeatureFactory sensorFeatureFactory = SensorFeatureFactory.getInstance();
        if (Features.getInstance().isFeature(sensorFeatureFactory.ORIENTATION_SENSORS))
        {
            AccelerometerSensorFactory.getInstance().setCompleteMotionGestureInputEventListener(new SingleKeyPressGameKeyFromMotionGestureEventListener());
        }
        else if (Features.getInstance().isFeature(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS))
        {
            AccelerometerSensorFactory.getInstance().setCompleteMotionGestureInputEventListener(new SingleKeyPressGameKeyFromMotionGestureEventListener());
        }
        else if (Features.getInstance().isFeature(sensorFeatureFactory.NO_ORIENTATION))
        {
            AccelerometerSensorFactory.getInstance().setCompleteMotionGestureInputEventListener(NoCompleteMotionGestureInputEventListener.getInstance());
        }
        else
        {
            { JR.Throw(new JException("Sensor Feature Not Set")); return; }
        }
        }
    }
}

