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

    public class LapInfo
    {
        public int32 numberOfLaps;
        public int32 totalLaps;
        public static LapInfo NULL_LAP_INFO;

        static this()
        {
            LapInfo.NULL_LAP_INFO = new LapInfo(-1);
        }
    

        public this(int32 totalLaps)
        {
        this.totalLaps = totalLaps;
        this.numberOfLaps = 1;
        }
    

        public virtual void add()
        {
        this.numberOfLaps++;
        }
    

        public virtual int32 getCurrentLap()
        {
        return this.numberOfLaps;
        }
    

        public virtual int32 getTotalLaps()
        {
        return this.totalLaps;
        }
    

        public virtual bool isDone()
        {
        if (this.numberOfLaps >= this.totalLaps)
        {
            return true;
        }
        return false;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("isDone: ");
        stringBuffer.appendboolean(this.isDone());
        stringBuffer.append_(" CurrentLap: ");
        stringBuffer.appendint(this.getCurrentLap());
        stringBuffer.append_(" Total Laps: ");
        stringBuffer.appendint(this.getTotalLaps());
        return JR.toString(stringBuffer);
        }
    }
}

