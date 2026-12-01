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

    public class NullUtil
    {
        public Object NULL_OBJECT;
        public String NULL_CLASS;
        public Object[] NULL_OBJECT_ARRAY;
        public char16[] NULL_CHAR_ARRAY;
        public int8[] NULL_BYTE_ARRAY;
        public int16[][] NULL_SHORT_ARRAY_ARRAY;
        public int32[] NULL_INT_ARRAY;
        public int32[][] NULL_INT_ARRAY_ARRAY;
        public int32[][][] NULL_INT_ARRAY_ARRAY_ARRAY;
        public float[] NULL_FLOAT_ARRAY;
        public static NullUtil instance;

        static this()
        {
            NullUtil.instance = new NullUtil();
        }

        public this()
        {
            this.jfields_NullUtil();
        }

        public void jfields_NullUtil()
        {
            this.NULL_OBJECT = new Object();
            this.NULL_CLASS = JR.getClass(this.NULL_OBJECT);
            this.NULL_OBJECT_ARRAY = new Object[0];
            this.NULL_CHAR_ARRAY = new char16[0];
            this.NULL_BYTE_ARRAY = new int8[0];
            this.NULL_SHORT_ARRAY_ARRAY = JR.newArray2<int16>(0, 0);
            this.NULL_INT_ARRAY = new int32[0];
            this.NULL_INT_ARRAY_ARRAY = JR.newArray2<int32>(0, 0);
            this.NULL_INT_ARRAY_ARRAY_ARRAY = JR.newArray3<int32>(0, 0, 0);
            this.NULL_FLOAT_ARRAY = new float[0];
        }
    

        public static NullUtil getInstance()
        {
        return NullUtil.instance;
        }
    }
}

