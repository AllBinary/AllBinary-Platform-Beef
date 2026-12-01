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

    public class AccelerometerSensorFactory
    {
        public static AllBinaryOrientationSensor allBinaryAccelerometerSensor;

        static this()
        {
            AccelerometerSensorFactory.allBinaryAccelerometerSensor = AllBinaryOrientationSensor.NULL_ALLBINARY_ORIENTATION_SENSOR;
        }

        public this()
        {
        }
    

        public static void init()
        {
        Features features = Features.getInstance();
        SensorFeatureFactory sensorFeatureFactory = SensorFeatureFactory.getInstance();
        if (features.isFeature(sensorFeatureFactory.ORIENTATION_SENSORS))
        {
            { JR.Throw(new JException("No Orientation Sensors")); return; }
        }
        else if (features.isFeature(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS))
        {
            { JR.Throw(new JException("No Simulation Sensors")); return; }
        }
        else if (features.isFeature(sensorFeatureFactory.NO_ORIENTATION))
        {
            AccelerometerSensorFactory.allBinaryAccelerometerSensor = new NoAccelerometerSensor();
        }
        else
        {
            { JR.Throw(new JException("Not Such SensorFeature")); return; }
        }
        }
    

        public static AllBinaryOrientationSensor getInstance()
        {
        return AccelerometerSensorFactory.allBinaryAccelerometerSensor;
        }
    }
}

