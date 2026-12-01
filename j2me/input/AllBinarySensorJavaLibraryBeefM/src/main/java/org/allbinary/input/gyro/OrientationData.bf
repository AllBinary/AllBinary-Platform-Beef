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

    public class OrientationData
    {
        public String ORIENTATION_SENSOR_INPUT;
        public String ORIENTATION_TYPE;
        public static OrientationData SINGLETON;

        static this()
        {
            OrientationData.SINGLETON = new OrientationData();
        }

        public void jfields_OrientationData()
        {
            this.ORIENTATION_SENSOR_INPUT = "Orientation Sensor Input";
            this.ORIENTATION_TYPE = "Orientation Type";
        }
    

        public this()
        {
            this.jfields_OrientationData();
        }
    

        public static OrientationData getInstance()
        {
        return OrientationData.SINGLETON;
        }
    }
}

