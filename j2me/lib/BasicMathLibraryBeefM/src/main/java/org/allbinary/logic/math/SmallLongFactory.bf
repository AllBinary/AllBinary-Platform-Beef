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

    public class SmallLongFactory
    {
        public int32 NEGATIVE_MAX;
        public int32 POSITIVE_MAX;
        public Object[] INTEGER_ARRAY;
        public String[] STRING_ARRAY;
        public int32 MIN;
        public int32 lastMin;
        public int32 lastNegativeMin;
        public static SmallLongFactory instance;

        static this()
        {
            SmallLongFactory.instance = new SmallLongFactory();
        }

        public void jfields_SmallLongFactory()
        {
            this.NEGATIVE_MAX = 500;
            this.POSITIVE_MAX = 0x2D1;
            this.INTEGER_ARRAY = new Object[this.NEGATIVE_MAX + this.POSITIVE_MAX];
            this.STRING_ARRAY = new String[this.NEGATIVE_MAX + this.POSITIVE_MAX];
            this.MIN = 0;
            this.lastMin = 0;
            this.lastNegativeMin = 0;
        }
    

        public static SmallLongFactory getInstance()
        {
        return SmallLongFactory.instance;
        }
    

        public virtual void initWithRange(int32 value, int32 negativeValue)
        {
        for (int32 index = value - 1; index >= this.lastMin; index--)
        {
            this.INTEGER_ARRAY[index + this.NEGATIVE_MAX] = JR.boxLong(index);
        }
        for (int32 index = negativeValue - 1; index >= this.lastNegativeMin; index--)
        {
            this.INTEGER_ARRAY[index] = JR.boxLong(-((index)));
        }
        if (this.lastMin < value)
        {
            this.lastMin = value;
            this.MIN = value;
        }
        if (this.lastNegativeMin < negativeValue)
        {
            this.lastNegativeMin = negativeValue;
        }
        }
    

        public virtual void init()
        {
        if (this.INTEGER_ARRAY[0] == null)
        {
            if ((this.lastMin < this.POSITIVE_MAX) || (this.lastNegativeMin < this.NEGATIVE_MAX))
            {
                for (int32 index = this.POSITIVE_MAX - 1; index >= this.lastMin; index--)
                {
                    this.INTEGER_ARRAY[index + this.NEGATIVE_MAX] = JR.boxLong(index);
                }
                for (int32 index = this.NEGATIVE_MAX - 1; index >= this.lastNegativeMin; index--)
                {
                    this.INTEGER_ARRAY[index] = JR.boxLong(-((index)));
                }
                this.lastMin = this.POSITIVE_MAX;
                this.lastNegativeMin = this.NEGATIVE_MAX;
            }
        }
        }
    

        public this()
        {
            this.jfields_SmallLongFactory();
        }
    

        public virtual Object getInstanceNoThrow(int64 index)
        {
        if ((index + this.NEGATIVE_MAX) > (((int32)this.INTEGER_ARRAY.Count) - 1))
        {
            return this.INTEGER_ARRAY[(-1) + this.NEGATIVE_MAX];
        }
        return this.INTEGER_ARRAY[(((int32)(index))) + this.NEGATIVE_MAX];
        }
    

        public virtual String getString(int32 index)
        {
        int32 i = index + this.NEGATIVE_MAX;
        if (this.STRING_ARRAY[i] == null)
        {
            this.STRING_ARRAY[i] = JR.toString(this.INTEGER_ARRAY[i]);
        }
        return this.STRING_ARRAY[i];
        }
    }
}

