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

    public class AllBinaryEventCircularPool : BaseCircularPool
    {
    

        public this(int32 max)
        {
        this.OBJECT_ARRAY = new Object[max];
        this.circularIndexUtil = CircularIndexUtil.createInstance(max);
        }
    

        public virtual void initAllBinaryEventCircularPool(AllBinaryEventObjectFactoryInterface allBinaryEventObjectFactoryInterface)
        {
        this.circularIndexUtil.setIndex(0);
        int32 size = this.circularIndexUtil.getSize();
        for (int32 index = 0; index < size; index++)
        {
            this.OBJECT_ARRAY[index] = allBinaryEventObjectFactoryInterface.getInstance();
        }
        }
    }
}

