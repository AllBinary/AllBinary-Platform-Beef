// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class SimpleFileUtil
    {
        public LogUtil logUtil;
        public Writer NULL_WRITER;
        public Reader NULL_READER;
        public CommonStrings commonStrings;
        public NullUtil nullUtil;
        public StreamUtil streamUtil;
        public static SimpleFileUtil instance;

        static this()
        {
            SimpleFileUtil.instance = new SimpleFileUtil();
        }

        public this()
        {
            this.jfields_SimpleFileUtil();
        }

        public void jfields_SimpleFileUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.NULL_WRITER = SimpleFileUtil.nullWriter();
            this.NULL_READER = SimpleFileUtil.nullReader();
            this.commonStrings = CommonStrings.getInstance();
            this.nullUtil = NullUtil.getInstance();
            this.streamUtil = StreamUtil.getInstance();
        }
    

        public static SimpleFileUtil getInstance()
        {
        return SimpleFileUtil.instance;
        }
    

        public static OutputStream nullOutputStream()
        {
        return NullOutputStream.NULL_OUTPUT_STREAM;
        }
    

        public static Writer nullWriter()
        {
        return NullWriter.NULL_WRITER;
        }
    

        public static Reader nullReader()
        {
        return NullReader.NULL_READER;
        }
    

        public virtual BasicArrayList loadFileAsList(InputStream inputStream, int32 max, int8[] byteArray1)
        {
        return this.loadFileAsListReturnLine(inputStream, max, byteArray1, 0);
        }
    

        public virtual BasicArrayList loadFileAsListReturnLine(InputStream inputStream, int32 max, int8[] byteArray1, int32 includeReturnLine)
        {
        BasicArrayList stringList = new BasicArrayListD();
        if (inputStream == null)
        {
            return stringList;
        }
        int8[] byteArray = this.nullUtil.NULL_BYTE_ARRAY;
        {
            ByteArrayOutputStream outputStream2 = new ByteArrayOutputStream(max);
            byteArray = this.streamUtil.getByteArray(inputStream, outputStream2, byteArray1);
            this.streamUtil.close(inputStream);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.streamUtil.close(inputStream);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
        }
        if (byteArray == null)
        {
            return stringList;
        }
        int32 size = ((int32)byteArray.Count);
        int32 index = 0;
        int32 startIndex = 0;
        int32 returnLine = 0;
        while (index < size)
        {
            startIndex = index;
            while ((index < (size - 1)) && (byteArray[index] != (((int8)(((char16)'\n'))))))
            {
                index++;
            }
            if (includeReturnLine == 0)
            {
                if ((index > 0) && (byteArray[index - 1] == (((int8)(((char16)'\r'))))))
                {
                    returnLine = 1;
                }
                else
                {
                    returnLine = 0;
                }
            }
            String s = JString.newString(byteArray, startIndex, (((index + includeReturnLine) - returnLine) - startIndex));
            stringList.add(s);
            index++;
        }
        return stringList;
        }
    

        public virtual String createStringFromArrayOfStrings(String[] stringArray)
        {
        StringMaker stringMaker = new StringMaker();
        int32 size = ((int32)stringArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            stringMaker.append_(stringArray[index]);
        }
        return JR.toString(stringMaker);
        }
    }
}

