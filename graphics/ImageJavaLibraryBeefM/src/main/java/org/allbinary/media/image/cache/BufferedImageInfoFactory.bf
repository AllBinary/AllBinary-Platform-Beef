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

    public class BufferedImageInfoFactory
    {
        public static HashMap hashMap;

        static this()
        {
            BufferedImageInfoFactory.hashMap = StdUtil.getInstance().createHashMap();
        }
    

        public this()
        {
        }
    

        public static BufferedImageInfo getInstance(int32 width, int32 height, int32 type)
        {
        StringMaker stringbuffer = new StringMaker();
        stringbuffer.appendint(width);
        stringbuffer.appendint(height);
        stringbuffer.appendint(type);
        String key = JR.toString(stringbuffer);
        BufferedImageInfo bufferedImageInfo = ((BufferedImageInfo)(Object)(BufferedImageInfoFactory.hashMap.get(key)));
        if (bufferedImageInfo == null)
        {
            bufferedImageInfo = new BufferedImageInfo(width, height, type);
            BufferedImageInfoFactory.hashMap.put(key, bufferedImageInfo);
        }
        return bufferedImageInfo;
        }
    }
}

