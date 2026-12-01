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

    public class IntArrayUtil
    {
    

        public this()
        {
        }
    

        public static String toString(int32[] array)
        {
        StringMaker stringBuffer = new StringMaker();
        for (int32 index = 0; index < ((int32)array.Count); index++)
        {
            stringBuffer.appendint(array[index]);
            if (index < ((int32)array.Count))
            {
                stringBuffer.append_(", ");
            }
        }
        return JR.toString(stringBuffer);
        }
    

        public static String toString(int32[][] array)
        {
        StringMaker stringBuffer = new StringMaker();
        for (int32 index = 0; index < ((int32)array.Count); index++)
        {
            stringBuffer.append_("{");
            for (int32 index2 = 0; index2 < ((int32)array[index].Count); index2++)
            {
                stringBuffer.appendint(((int32)(array[index][index2])));
                if (index2 < (((int32)array[index].Count) - 1))
                {
                    stringBuffer.append_(", ");
                }
            }
            stringBuffer.append_("}");
            if (index < (((int32)array.Count) - 1))
            {
                stringBuffer.append_(", \n");
            }
        }
        return JR.toString(stringBuffer);
        }
    

        public static String toString(int32[][][] array)
        {
        StringMaker stringBuffer = new StringMaker();
        for (int32 index = 0; index < ((int32)array.Count); index++)
        {
            stringBuffer.append_("{");
            for (int32 index2 = 0; index2 < ((int32)array[index].Count); index2++)
            {
                stringBuffer.append_("{");
                for (int32 index3 = 0; index3 < ((int32)array[index][index2].Count); index3++)
                {
                    stringBuffer.appendint(((int32)(array[index][index2][index3])));
                    if (index3 < (((int32)array[index][index2].Count) - 1))
                    {
                        stringBuffer.append_(", ");
                    }
                }
                stringBuffer.append_("}");
                if (index2 < (((int32)array[index].Count) - 1))
                {
                    stringBuffer.append_(", ");
                }
            }
            stringBuffer.append_("}");
            if (index < (((int32)array.Count) - 1))
            {
                stringBuffer.append_(", \n");
            }
        }
        return JR.toString(stringBuffer);
        }
    }
}

