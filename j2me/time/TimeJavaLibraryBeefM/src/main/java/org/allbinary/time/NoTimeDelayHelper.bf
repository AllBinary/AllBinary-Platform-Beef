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

    public class NoTimeDelayHelper : TimeDelayHelper
    {
        public static NoTimeDelayHelper SINGLETON;

        static this()
        {
            NoTimeDelayHelper.SINGLETON = new NoTimeDelayHelper();
        }
    

        public this() : base(0)
        {
        
        }
    

        public override bool isTimeTNT()
        {
        return true;
        }
    

        public override bool isTimeSinceTNT(int32 delay)
        {
        return true;
        }
    

        public override bool isTime(int64 currentTime)
        {
        return true;
        }
    

        public override bool isTimeSince(int32 delay, int64 currentTime)
        {
        return true;
        }
    }
}

