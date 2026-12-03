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

    public class SmallIntegerSingletonFactory
    {
        public int32 NEGATIVE_MAX;
        public int32 POSITIVE_MAX;
        public Object[] INTEGER_ARRAY;
        public String[] STRING_ARRAY;
        public int32 MIN;
        public int32 lastMin;
        public int32 lastNegativeMin;
        public static SmallIntegerSingletonFactory instance;

        static this()
        {
            SmallIntegerSingletonFactory.instance = new SmallIntegerSingletonFactory();
        }

        public void jfields_SmallIntegerSingletonFactory()
        {
            this.NEGATIVE_MAX = 500;
            this.POSITIVE_MAX = 0x2D1;
            this.INTEGER_ARRAY = new Object[this.NEGATIVE_MAX + this.POSITIVE_MAX];
            this.STRING_ARRAY = new String[this.NEGATIVE_MAX + this.POSITIVE_MAX];
            this.MIN = 0;
            this.lastMin = 0;
            this.lastNegativeMin = 0;
        }
    

        public static SmallIntegerSingletonFactory getInstance()
        {
        return SmallIntegerSingletonFactory.instance;
        }
    

        public virtual int32 getMin()
        {
        int32 minAllowed = this.getMinAllowed();
        if (this.MIN <= minAllowed)
        {
            if (J2MEUtil.isJ2ME())
            {
            }
            else if (AndroidUtil.isAndroid())
            {
                LogUtil logUtil = LogUtil.getInstance();
                logUtil.putF(JR.toString(new StringMaker().append_("Android InputFactory was initialized before GameMidlet: ").appendint(this.MIN)), this, "getMin");
                this.initWithRange(0x291, 6);
            }
            else
            {
                LogUtil logUtil = LogUtil.getInstance();
                logUtil.putF(JR.toString(new StringMaker().append_("InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ").appendint(this.MIN)), this, "getMin");
                this.initWithRange(0x2D0, 6);
            }
        }
        if (this.MIN <= minAllowed)
        {
            LogUtil logUtil = LogUtil.getInstance();
            logUtil.put("This means you loaded the InputFactory before determining the platform input size requirements.", this, "getMin", new JException());
        }
        return this.MIN;
        }
    

        public int32 getMinAllowed()
        {
        if (J2MEUtil.isJ2ME())
        {
            return 0;
        }
        else
        {
            if (AndroidUtil.isAndroid())
            {
                return 0x101;
            }
            else
            {
                return 23;
            }
        }
        }
    

        public virtual void initWithRange(int32 value, int32 negativeValue)
        {
        for (int32 index = value - 1; index >= this.lastMin; index--)
        {
            this.INTEGER_ARRAY[index + this.NEGATIVE_MAX] = JR.boxInteger(index);
        }
        for (int32 index = negativeValue - 1; index >= this.lastNegativeMin; index--)
        {
            this.INTEGER_ARRAY[index] = JR.boxInteger(-((index)));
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
        if ((this.lastMin < this.POSITIVE_MAX) || (this.lastNegativeMin < this.NEGATIVE_MAX))
        {
            for (int32 index = this.POSITIVE_MAX - 1; index >= this.lastMin; index--)
            {
                this.INTEGER_ARRAY[index + this.NEGATIVE_MAX] = JR.boxInteger(index);
            }
            for (int32 index = this.NEGATIVE_MAX - 1; index >= this.lastNegativeMin; index--)
            {
                this.INTEGER_ARRAY[index] = JR.boxInteger(-((index)));
            }
            this.lastMin = this.POSITIVE_MAX;
            this.MIN = this.lastMin;
            this.lastNegativeMin = this.NEGATIVE_MAX;
        }
        }
    

        public this()
        {
            this.jfields_SmallIntegerSingletonFactory();
        this.initWithRange(23, 0);
        }
    

        public virtual Object getAt(int32 index)
        {
        return this.INTEGER_ARRAY[index + this.NEGATIVE_MAX];
        }
    

        public virtual Object getAtNoThrow(int32 index)
        {
        if ((index + this.NEGATIVE_MAX) > (((int32)this.INTEGER_ARRAY.Count) - 1))
        {
            return this.INTEGER_ARRAY[(-1) + this.NEGATIVE_MAX];
        }
        return this.INTEGER_ARRAY[index + this.NEGATIVE_MAX];
        }
    

        public virtual Object createInstance(int32 index)
        {
        Object integer = this.getAt(index);
        if (integer == null)
        {
            integer = JR.boxInteger(index);
        }
        return integer;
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

