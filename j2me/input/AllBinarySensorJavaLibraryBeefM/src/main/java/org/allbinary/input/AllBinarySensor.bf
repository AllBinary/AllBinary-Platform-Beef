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

    public class AllBinarySensor : AllBinarySensorListener
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public static AllBinarySensor NULL_ALLBINARY_SENSOR;
        public static int32 max;

        static this()
        {
            AllBinarySensor.NULL_ALLBINARY_SENSOR = new AllBinarySensor();
            AllBinarySensor.max = 100;
        }

        public void jfields_AllBinarySensor()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_AllBinarySensor();
        }
    

        public virtual void init()
        {
        }
    

        public virtual void update()
        {
        }
    

        public static void setMax(int32 max)
        {
        AllBinarySensor.max = max;
        }
    

        public static int32 getMax()
        {
        return AllBinarySensor.max;
        }
    

        public virtual int32 getId()
        {
        return AllBinarySensor.getMax();
        }
    

        public virtual void shutdown()
        {
        this.logUtil.putF(this.commonStrings.START, this, "shutdown");
        }
    

        public virtual void onSensorChange()
        {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
        }
    }
}

