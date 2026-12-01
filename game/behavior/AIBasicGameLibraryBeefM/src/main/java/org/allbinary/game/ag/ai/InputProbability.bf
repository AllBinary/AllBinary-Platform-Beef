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

    public class InputProbability
    {
        public Object[][] likelyhoodIntegerArray;
        public Object[] repeatLikelyhoodIntegerArray;
        public int32 max;
        public TimeDelayHelper timeDelayHelper;
        public static Object INPUT_PROBABILITY;

        static this()
        {
            InputProbability.INPUT_PROBABILITY = SmallIntegerSingletonFactory.getInstance().getAt(0);
        }
    

        public this(Object[][] likelyhoodIntegerArray, Object[] repeatLikelyhoodIntegerArray, int32 max, TimeDelayHelper timeDelayHelper)
        {
        this.likelyhoodIntegerArray = likelyhoodIntegerArray;
        this.repeatLikelyhoodIntegerArray = repeatLikelyhoodIntegerArray;
        this.max = max;
        this.timeDelayHelper = timeDelayHelper;
        }
    

        public virtual Object[][] getLikelyhoodIntegerArray()
        {
        return this.likelyhoodIntegerArray;
        }
    

        public virtual Object[] getRepeatLikelyhoodIntegerArray()
        {
        return this.repeatLikelyhoodIntegerArray;
        }
    

        public virtual int32 getMax()
        {
        return this.max;
        }
    

        public virtual TimeDelayHelper getTimeDelayHelper()
        {
        return this.timeDelayHelper;
        }
    

        public virtual ABHashtable toHashtable()
        {
        ABHashtable hashtable = StdUtil.getInstance().createHashtable();
        hashtable.put(InputProbability.INPUT_PROBABILITY, this);
        return hashtable;
        }
    }
}

