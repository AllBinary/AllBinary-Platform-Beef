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

    public class AllBinaryVibration : AllBinaryVibrationME
    {
        public static AllBinaryVibrationME VIBRATION;

        static this()
        {
            AllBinaryVibration.VIBRATION = AllBinaryNoVibration.NO_VIBRATION;
        }
    

        public this()
        {
        }
    

        public static AllBinaryVibrationME getInstance()
        {
        return AllBinaryVibration.VIBRATION;
        }
    

        public static void init()
        {
        if (GameConfigurationCentral.getInstance().VIBRATION.getValue().intValue() == 0)
        {
            AllBinaryVibration.VIBRATION = AllBinaryNoVibration.NO_VIBRATION;
        }
        else
        {
            AllBinaryVibration.VIBRATION = new AllBinaryVibration();
        }
        }
    

        public override void vibrate(int32 duration, int32 type, int32 volume)
        {
        }
    }
}

