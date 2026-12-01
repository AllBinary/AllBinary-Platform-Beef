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

    public class NullRecordComparator : RecordComparator
    {
        public static NullRecordComparator NULL_RECORD_COMPARATOR;

        static this()
        {
            NullRecordComparator.NULL_RECORD_COMPARATOR = new NullRecordComparator();
        }

        public this()
        {
        }
    

        public virtual int32 compare(int8[] rec1, int8[] rec2)
        {
        return 0;
        }
    }
}

