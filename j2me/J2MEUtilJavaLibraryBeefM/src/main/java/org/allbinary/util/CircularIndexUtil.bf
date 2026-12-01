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

    public class CircularIndexUtil
    {
        public int32 index;
        public int32 lastIndex;
        public int32 size;
        public static CircularIndexUtil NULL_CIRCULAR_INDEX_UTIL;

        static this()
        {
            CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL = new CircularIndexUtil(0, 0);
        }

        public void jfields_CircularIndexUtil()
        {
            this.index = 0;
            this.lastIndex = 0;
            this.size = 0;
        }
    

        public this(int32 index, int32 size)
        {
            this.jfields_CircularIndexUtil();
        this.setSize(size);
        this.setIndex(index);
        }
    

        public virtual int32 next()
        {
        if (this.index >= this.lastIndex)
        {
            this.index = 0;
        }
        else
        {
            this.index++;
        }
        return this.index;
        }
    

        public virtual int32 previous()
        {
        if (this.index < 1)
        {
            this.index = this.lastIndex;
        }
        else
        {
            this.index--;
        }
        return this.index;
        }
    

        public virtual void setIndex(int32 index)
        {
        if (index > this.lastIndex)
        {
            return;
        }
        this.index = index;
        }
    

        public virtual int32 getIndex()
        {
        return this.index;
        }
    

        public static CircularIndexUtil createInstance(int32 max)
        {
        return new CircularIndexUtil(0, max);
        }
    

        public static CircularIndexUtil createInstanceAt(int32 index, int32 max)
        {
        return new CircularIndexUtil(index, max);
        }
    

        public virtual void setSize(int32 size)
        {
        this.size = size;
        this.lastIndex = size - 1;
        this.index = 0;
        }
    

        public virtual int32 getSize()
        {
        return this.size;
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_(CommonLabels.getInstance().INDEX_LABEL).appendint(this.index).append_("lastIndex: ").appendint(this.lastIndex).append_("size: ").appendint(this.size));
        }
    }
}

