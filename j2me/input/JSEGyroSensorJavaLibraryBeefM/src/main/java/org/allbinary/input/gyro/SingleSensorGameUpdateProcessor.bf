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

    public class SingleSensorGameUpdateProcessor : SensorGameUpdateProcessor
    {
        public Processor accelerometerSensorUpdateProcessor;
        public Processor gyroSensorUpdateProcessor;

        public this()
        {
            this.jfields_SingleSensorGameUpdateProcessor();
        }

        public void jfields_SingleSensorGameUpdateProcessor()
        {
            this.accelerometerSensorUpdateProcessor = new AccelerometerSensorUpdateProcessor();
            this.gyroSensorUpdateProcessor = new GyroSensorUpdateProcessor();
        }
    

        public override void process(Object anyType)
        {
        this.setNoSensors();
        }
    

        public override void sendNotifications(Object anyType)
        {
        }
    }
}

