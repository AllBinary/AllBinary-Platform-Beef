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

    public class PrimitiveLongSingleton
    {
        public char16[] UNK;
        public int8[] NUMBER_ARRAY;
        public char16[] NUMBER_CHAR_ARRAY;
        public char16[][] NUMBER_CHAR_ARRAYS;
        public char16[] ZERO;
        public static PrimitiveLongSingleton instance;

        static this()
        {
            PrimitiveLongSingleton.instance = new PrimitiveLongSingleton();
        }

        public this()
        {
            this.jfields_PrimitiveLongSingleton();
        }

        public void jfields_PrimitiveLongSingleton()
        {
            this.UNK = new char16[] (((char16)'U'), ((char16)'n'), ((char16)'k'));
            this.NUMBER_ARRAY = new int8[] (0, 1, 2, 3, 4, 5, 6, 7, 8, 9);
            this.NUMBER_CHAR_ARRAY = new char16[] (((char16)'0'), ((char16)'1'), ((char16)'2'), ((char16)'3'), ((char16)'4'), ((char16)'5'), ((char16)'6'), ((char16)'7'), ((char16)'8'), ((char16)'9'));
            this.NUMBER_CHAR_ARRAYS = new char16[][] (new char16[] (((char16)'0')), new char16[] (((char16)'1')), new char16[] (((char16)'2')), new char16[] (((char16)'3')), new char16[] (((char16)'4')), new char16[] (((char16)'5')), new char16[] (((char16)'6')), new char16[] (((char16)'7')), new char16[] (((char16)'8')), new char16[] (((char16)'9')));
            this.ZERO = new char16[] (this.NUMBER_CHAR_ARRAY[0]);
        }
    

        public static PrimitiveLongSingleton getInstance()
        {
        return PrimitiveLongSingleton.instance;
        }
    

        public virtual int8 getNumberFromChar(char16 numberAsChar)
        {
        int32 size = ((int32)this.NUMBER_CHAR_ARRAY.Count);
        for (int32 index = 0; index < size; index++)
        {
            if (this.NUMBER_CHAR_ARRAY[index] == numberAsChar)
            {
                return this.NUMBER_ARRAY[index];
            }
        }
        { JR.Throw(new JException(JR.toString(new StringMaker().append_("numberAsChar was not in array: ").appendchar(numberAsChar)))); return default; }
        }
    }
}

