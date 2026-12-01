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

    public class Time
    {
        public Object timeLong;
    

        public this(String time)
        {
        this.timeLong = JR.boxLong(time);
        }
    

        public this(int64 time)
        {
        this.timeLong = JR.boxLong(time);
        }
    

        public virtual Object getLong()
        {
        return this.timeLong;
        }
    

        public virtual int64 getlong()
        {
        return JR.longValue(this.timeLong);
        }
    

        public override String toString()
        {
        return JR.toString(this.getLong());
        }
    }
}

