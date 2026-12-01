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

    public class BaseCircularPool
    {
        public CircularIndexUtil circularIndexUtil;
        public Object[] OBJECT_ARRAY;

        public this()
        {
            this.jfields_BaseCircularPool();
        }

        public void jfields_BaseCircularPool()
        {
            this.circularIndexUtil = CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL;
            this.OBJECT_ARRAY = NullUtil.getInstance().NULL_OBJECT_ARRAY;
        }
    

        public virtual Object getNextInstance()
        {
        Object anyType = this.OBJECT_ARRAY[this.circularIndexUtil.getIndex()];
        this.circularIndexUtil.next();
        return anyType;
        }
    

        public virtual void init(AllBinaryObjectFactoryInterface allBinaryObjectFactoryInterface)
        {
        this.circularIndexUtil.setIndex(0);
        int32 size = this.circularIndexUtil.getSize();
        for (int32 index = 0; index < size; index++)
        {
            this.OBJECT_ARRAY[index] = allBinaryObjectFactoryInterface.getInstance();
        }
        }
    

        public virtual Object getInstance(int32 index)
        {
        return this.OBJECT_ARRAY[index];
        }
    }
}

