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

    public class LogBuffer
    {
        public LogUtil logUtil;
        public BasicArrayList logEntryVector;

        public void jfields_LogBuffer()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_LogBuffer();
        this.logEntryVector = new BasicArrayListD();
        }
    

        public virtual void add(Log log)
        {
        this.logEntryVector.add(log);
        }
    

        public virtual void logAll()
        {
        int32 size = this.logEntryVector.size();
        for (int32 index = 0; index < size; index++)
        {
            Log log = ((Log)(Object)(this.logEntryVector.get(index)));
            this.logUtil.putL(log);
        }
        }
    }
}

