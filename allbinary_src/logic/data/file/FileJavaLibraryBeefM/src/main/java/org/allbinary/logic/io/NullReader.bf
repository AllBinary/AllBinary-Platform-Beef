// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class NullReader : Reader
    {
        public static NullReader NULL_READER;

        static this()
        {
            NullReader.NULL_READER = new NullReader();
        }

        public this()
        {
        }
    

        public override int32 read()
        {
        return -1;
        }
    

        public override int32 read(char16[] cbuf, int32 off, int32 len)
        {
        return -1;
        }
    

        public override bool ready()
        {
        return false;
        }
    

        public override int64 skip(int64 n)
        {
        return 0L;
        }
    

        public override void close()
        {
        }
    }
}

