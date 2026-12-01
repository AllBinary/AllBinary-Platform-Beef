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

    public class NullWriter : Writer
    {
        public static NullWriter NULL_WRITER;

        static this()
        {
            NullWriter.NULL_WRITER = new NullWriter();
        }

        public this()
        {
        }
    

        public override void write(int32 c)
        {
        }
    

        public override void write(char16[] cbuf, int32 off, int32 len)
        {
        }
    

        public override void write(String str)
        {
        }
    

        public override void write(String str, int32 off, int32 len)
        {
        }
    

        public override void flush()
        {
        }
    

        public override void close()
        {
        }
    }
}

