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

    public class BufferedLineReader
    {
        public BufferedReader tmpIn;
    

        public this(AbFile file)
        {
        this.tmpIn = new BufferedReader(new FileReader(AbFileNativeUtil.get(file)));
        }
    

        public virtual void readUpToLines(int64 readAheadIndex)
        {
        }
    

        public virtual String readLine()
        {
        return this.tmpIn.readLine();
        }
    

        public virtual bool ready()
        {
        return this.tmpIn.ready();
        }
    

        public virtual int64 getSize()
        {
        return 0;
        }
    

        public virtual int32 getCurrent()
        {
        return 0;
        }
    }
}

