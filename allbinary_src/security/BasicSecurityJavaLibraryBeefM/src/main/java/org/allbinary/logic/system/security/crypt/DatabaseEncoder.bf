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

    public class DatabaseEncoder
    {
    

        public this()
        {
        }
    

        public static String encode(int8[] value)
        {
        {
            int8[] array = value;
            StringMaker stringBuffer = new StringMaker();
            for (int32 index = 0; index < ((int32)array.Count); index++)
            {
                stringBuffer.append_(JR.toString(JR.boxByte(array[index])));
                if (index < (((int32)array.Count) - 1))
                {
                    stringBuffer.append_(CommonSeps.getInstance().SPACE);
                }
            }
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, "DatabaseEncoder", "decode", e);
            return StringUtil.getInstance().EMPTY_STRING;
        }
        }
    

        public static int8[] decode(String value)
        {
        {
            Tokenizer tokenizer = new Tokenizer(CommonSeps.getInstance().SPACE);
            BasicArrayList vector = tokenizer.getTokensFromString(value, new BasicArrayListD());
            int32 size = vector.size();
            int8[] decode = new int8[size];
            String byteOfData = null;
            for (int32 index = 0; index < size; index++)
            {
                byteOfData = ((String)(Object)(vector.objectArray[index]));
                decode[index] = JByte.parseByte(byteOfData);
            }
            return decode;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putSE(commonStrings.EXCEPTION, "DatabaseEncoder", "decode", e);
            return NullUtil.getInstance().NULL_BYTE_ARRAY;
        }
        }
    }
}

