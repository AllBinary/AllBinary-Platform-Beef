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

    public class BasicColorArrayIndexer
    {
        public BasicColor[] basicColorArray;
        public CircularIndexUtil circularIndexUtil;
    

        public this(BasicColor[] basicColorArray)
        {
        this.basicColorArray = basicColorArray;
        this.circularIndexUtil = CircularIndexUtil.createInstance(((int32)this.basicColorArray.Count));
        }
    

        public virtual void next()
        {
        this.circularIndexUtil.next();
        }
    

        public virtual BasicColor get()
        {
        return this.basicColorArray[this.circularIndexUtil.getIndex()];
        }
    

        public virtual BasicColor[] getBasicColorArray()
        {
        return this.basicColorArray;
        }
    }
}

