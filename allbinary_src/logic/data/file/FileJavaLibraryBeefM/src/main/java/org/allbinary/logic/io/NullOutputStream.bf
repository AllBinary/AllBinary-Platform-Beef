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

    public class NullOutputStream : OutputStream
    {
        public static NullOutputStream NULL_OUTPUT_STREAM;

        static this()
        {
            NullOutputStream.NULL_OUTPUT_STREAM = new NullOutputStream();
        }

        public this()
        {
        }
    

        public override void write(int32 b)
        {
        }
    

        public override void write(int8[] b, int32 off, int32 len)
        {
        }
    

        public override void close()
        {
        }
    }
}

