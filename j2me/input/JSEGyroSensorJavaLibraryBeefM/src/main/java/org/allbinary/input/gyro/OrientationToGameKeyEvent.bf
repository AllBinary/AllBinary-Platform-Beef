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

    public class OrientationToGameKeyEvent
    {
        public AllBinaryOrientationSensor allBinaryGyroSensor;
        public int32 MIN;

        public void jfields_OrientationToGameKeyEvent()
        {
            this.MIN = 15;
        }
    

        public this()
        {
            this.jfields_OrientationToGameKeyEvent();
        if (Features.getInstance().isFeature(SensorFeatureFactory.getInstance().NO_ORIENTATION))
        {
            this.allBinaryGyroSensor = new NoGyroSensor();
        }
        else
        {
            { JR.Throw(new JException("Not Such Feature")); return; }
        }
        }
    

        public virtual void setAllBinaryGyroSensor(AllBinaryOrientationSensor allBinaryGyroSensor)
        {
        this.allBinaryGyroSensor = allBinaryGyroSensor;
        }
    

        public virtual AllBinaryOrientationSensor getAllBinaryGyroSensor()
        {
        return this.allBinaryGyroSensor;
        }
    

        public virtual void process()
        {
        }
    

        public void updateGameKeyEvents(Orientation orientation, int32 yaw, int32 pitch, int32 roll)
        {
        }
    }
}

