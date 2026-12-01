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

    public class AllBinaryNoVibration : AllBinaryVibrationME
    {
        public static AllBinaryVibrationME NO_VIBRATION;

        static this()
        {
            AllBinaryNoVibration.NO_VIBRATION = new AllBinaryNoVibration();
        }

        public this()
        {
        }
    

        public override void vibrate(int32 duration, int32 type, int32 volume)
        {
        }
    }
}

