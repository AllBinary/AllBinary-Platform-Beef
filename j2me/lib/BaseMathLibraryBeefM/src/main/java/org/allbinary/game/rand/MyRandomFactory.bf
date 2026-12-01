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

    public class MyRandomFactory
    {
        public MathUtil mathUtil;
        public Random rand;
        public static MyRandomFactory instance;

        static this()
        {
            MyRandomFactory.instance = new MyRandomFactory();
        }

        public void jfields_MyRandomFactory()
        {
            this.mathUtil = MathUtil.getInstance();
        }
    

        public static MyRandomFactory getInstance()
        {
        return MyRandomFactory.instance;
        }
    

        public this()
        {
            this.jfields_MyRandomFactory();
        this.rand = new Random(JSystem.currentTimeMillis());
        }
    

        public virtual void setSeed(int64 seed)
        {
        this.rand = new Random(seed);
        }
    

        public virtual int32 getNextInt(int32 range)
        {
        int32 div = (JInteger.MAX_VALUE / range) + 1;
        return (this.rand.nextInt() / div);
        }
    

        public virtual int32 getAbsoluteNextInt(int32 range)
        {
        return this.mathUtil.abs(this.getNextInt(range));
        }
    

        public virtual int32 getAbsoluteNextIntAllowZero(int32 range)
        {
        if (range == 0)
        {
            return 0;
        }
        else
        {
            return this.mathUtil.abs(this.getNextInt(range));
        }
        }
    

        public virtual void shuffle(int32[] intArray)
        {
        this.shuffleTotal(intArray, ((int32)intArray.Count) * 7);
        }
    

        public virtual void shuffleTotal(int32[] intArray, int32 shuffleTotal)
        {
        int32 size = ((int32)intArray.Count);
        int32 randomIndex = 0;
        int32 randomIndex2 = 0;
        int32 value = 0;
        for (int32 index = 0; index < shuffleTotal; index++)
        {
            randomIndex = this.getAbsoluteNextIntAllowZero(size);
            randomIndex2 = this.getAbsoluteNextIntAllowZero(size);
            value = intArray[randomIndex];
            intArray[randomIndex] = intArray[randomIndex2];
            intArray[randomIndex2] = value;
        }
        }
    

        public virtual void shuffle2(int32[] intArray, int32[] intArray2)
        {
        this.shuffle2Total(intArray, intArray2, ((int32)intArray.Count) * 7);
        }
    

        public virtual void shuffle2Total(int32[] intArray, int32[] intArray2, int32 shuffleTotal)
        {
        int32 size = ((int32)intArray.Count);
        int32 randomIndex = 0;
        int32 randomIndex2 = 0;
        int32 value = 0;
        int32 value2 = 0;
        for (int32 index = 0; index < shuffleTotal; index++)
        {
            randomIndex = this.getAbsoluteNextIntAllowZero(size);
            randomIndex2 = this.getAbsoluteNextIntAllowZero(size);
            value = intArray[randomIndex];
            value2 = intArray2[randomIndex];
            intArray[randomIndex] = intArray[randomIndex2];
            intArray[randomIndex2] = value;
            intArray2[randomIndex] = intArray2[randomIndex2];
            intArray2[randomIndex2] = value2;
        }
        }
    

        public static void main(String[] args)
        {
        MyRandomFactory randomFactory = MyRandomFactory.getInstance();
        StringMaker stringBuilder = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        int32 size2 = 100;
        for (int32 index = 0; index < size2; index++)
        {
            stringBuilder.appendint(randomFactory.getAbsoluteNextInt(3)).append_(commonSeps.COMMA);
        }
        JSystem.out_.println(JR.toString(stringBuilder));
        stringBuilder.delete_(0, stringBuilder.length());
        int32[] intArray = new int32[52];
        int32[] intArray2 = new int32[52];
        int32 size = ((int32)intArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            intArray[index] = index;
            intArray2[index] = index;
        }
        randomFactory.shuffle2(intArray, intArray2);
        for (int32 index = 0; index < size; index++)
        {
            stringBuilder.appendint(intArray[index]).append_(commonSeps.COMMA);
        }
        JSystem.out_.println(JR.toString(stringBuilder));
        stringBuilder.delete_(0, stringBuilder.length());
        for (int32 index = 0; index < size; index++)
        {
            stringBuilder.appendint(intArray2[index]).append_(commonSeps.COMMA);
        }
        JSystem.out_.println(JR.toString(stringBuilder));
        bool found = false;
        for (int32 index = 0; index < size; index++)
        {
            found = false;
            for (int32 index2 = 0; index2 < size; index2++)
            {
                if (intArray[index2] == index)
                {
                    found = true;
                }
            }
            if (!(found))
            {
                { JR.Throw(new JRuntimeException()); return; }
            }
        }
        }
    }
}

