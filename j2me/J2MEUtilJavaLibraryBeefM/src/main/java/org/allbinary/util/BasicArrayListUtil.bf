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

    public class BasicArrayListUtil
    {
        public BasicArrayList[][] NULL_ARRAY_OF_ARRAY;
        public MyRandomFactory myRandomFactory;
        public BasicArrayList immutableInstance;
        public static BasicArrayListUtil instance;

        static this()
        {
            BasicArrayListUtil.instance = new BasicArrayListUtil();
        }

        public this()
        {
            this.jfields_BasicArrayListUtil();
        }

        public void jfields_BasicArrayListUtil()
        {
            this.NULL_ARRAY_OF_ARRAY = JR.newArray2<BasicArrayList>(0, 0);
            this.myRandomFactory = MyRandomFactory.getInstance();
            this.immutableInstance = new ImmutableBasicArrayList("Immutable", 0);
        }
    

        public static BasicArrayListUtil getInstance()
        {
        return BasicArrayListUtil.instance;
        }
    

        public virtual Object getRandom(BasicArrayList list)
        {
        int32 i_random = this.getRandomIndex(list);
        return list.objectArray[i_random];
        }
    

        public virtual int32 getRandomIndex(BasicArrayList list)
        {
        return this.myRandomFactory.getAbsoluteNextInt(list.size());
        }
    

        public virtual void reverse(BasicArrayList list)
        {
        int32 lastMinusOneIndex = list.size() - 2;
        Object temp = null;
        int32 size = lastMinusOneIndex / 2;
        int32 secondSwapIndex = 0;
        for (int32 index = 0; index <= size; index++)
        {
            secondSwapIndex = lastMinusOneIndex - index;
            temp = list.removeAt(index);
            list.addAt(index, list.removeAt(secondSwapIndex));
            list.addAt(secondSwapIndex + 1, temp);
        }
        }
    

        public virtual String log(BasicArrayList list)
        {
        String S_LABEL = " s: ";
        int32 size = list.size();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(CommonLabels.getInstance().TOTAL_LABEL);
        stringBuffer.appendint(size);
        for (int32 index = size - 1; index >= 0; index--)
        {
            BasicArrayList usedList = ((BasicArrayList)(Object)(list.objectArray[index]));
            stringBuffer.append_(S_LABEL);
            stringBuffer.appendint(usedList.size());
        }
        return JR.toString(stringBuffer);
        }
    

        public virtual BasicArrayList getImmutableInstance()
        {
        return this.immutableInstance;
        }
    

        public static void main(String[] args)
        {
        CommonPhoneStrings commonPhoneStrings = CommonPhoneStrings.getInstance();
        BasicArrayList list = new BasicArrayListD();
        list.add(commonPhoneStrings.ONE);
        list.add(commonPhoneStrings.TWO);
        list.add(commonPhoneStrings.THREE);
        list.add(commonPhoneStrings.FOUR);
        list.add(commonPhoneStrings.FIVE);
        list.add(commonPhoneStrings.SIX);
        list.add(commonPhoneStrings.SEVEN);
        list.add(commonPhoneStrings.EIGHT);
        list.add(commonPhoneStrings.NINE);
        BasicArrayListUtil.getInstance().reverse(list);
        JSystem.out_.println(JR.toString(list));
        }
    }
}

