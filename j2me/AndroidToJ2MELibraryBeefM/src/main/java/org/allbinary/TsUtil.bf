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

    public class TsUtil
    {
        public static TsUtil instance;

        static this()
        {
            TsUtil.instance = new TsUtil();
        }

        public this()
        {
        }
    

        public static TsUtil getInstance()
        {
        return TsUtil.instance;
        }
    

        public virtual double longBitsToDouble(int64 bits)
        {
        return JDouble.longBitsToDouble(bits);
        }
    

        public virtual float intBitsToFloat(int32 bits)
        {
        return JFloat.intBitsToFloat(bits);
        }
    

        public virtual int32 hashCode(Object anyType)
        {
        return JR.hashCode(anyType);
        }
    

        public virtual void waitFor(Object any, int64 timeoutMillis)
        {
        Object anyType = ((Object)(any));
        JR.wait(anyType, timeoutMillis);
        }
    

        public virtual int8[] getRecord(Object anyType, int32 recordId)
        {
        RecordStore recordStore = ((RecordStore)(Object)(anyType));
        int8[] data = null;
        {
            data = new int8[recordStore.getRecordSize(recordId)];
            recordStore.getRecord(recordId, data, 0);
        }
        return ((((int32)data.Count) < 1) ? (NullUtil.getInstance().NULL_BYTE_ARRAY) : (data));
        }
    

        public virtual int32 compareTo(String a, String b)
        {
        return JString.compareTo(a, b);
        }
    

        public virtual bool equalIgnoreCase(String a, String b)
        {
        return JString.equalsIgnoreCase(a, b);
        }
    

        public virtual bool equalsNotstring(Object anyType, Object object2)
        {
        return JR.equals(anyType, object2);
        }
    

        public virtual ClassLoader getClassClassLoader(Object anyType)
        {
        return ClassLoader.getSystemClassLoader();
        }
    

        public virtual int32 toNumberFromChar(char16 value)
        {
        return ((int32)(value));
        }
    

        public virtual int32 toNumber(int32 value)
        {
        return value;
        }
    

        public virtual int8[] getByteArray(String string_)
        {
        return JString.getBytes(string_);
        }
    

        public virtual bool isItemListener(Displayable owner)
        {
        if ((owner is Form))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual void gc()
        {
        JSystem.gc();
        }
    }
}

