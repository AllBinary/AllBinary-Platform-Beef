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

    public class AllBinarySensorManager
    {
        public String ORIENTATION_SENSOR_INPUT;
        public String ORIENTATION_TYPE;
        public BasicArrayList list;
        public static Object instance;

        static this()
        {
            AllBinarySensorManager.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_AllBinarySensorManager()
        {
            this.ORIENTATION_SENSOR_INPUT = "Orientation Sensor Input";
            this.ORIENTATION_TYPE = "Orientation Type";
            this.list = new BasicArrayListD();
        }
    

        public static AllBinarySensorManager getInstance()
        {
        if (JR.same(AllBinarySensorManager.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            AllBinarySensorManager.instance = new AllBinarySensorManager();
        }
        return ((AllBinarySensorManager)(Object)(AllBinarySensorManager.instance));
        }
    

        public this()
        {
            this.jfields_AllBinarySensorManager();
        }
    

        public virtual void init()
        {
        }
    

        public virtual BasicArrayList getSensorNamesList()
        {
        return this.list;
        }
    

        public virtual void shutdown()
        {
        }
    }
}

