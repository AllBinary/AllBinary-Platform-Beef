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

    public class TestRemoteLogUtil
    {
        public const String PATH = "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\";
    

        public this()
        {
        Globals.getInstance().init(ClassLoader.getSystemClassLoader(), TestRemoteLogUtil.PATH);
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        logUtil.put(commonStrings.EXCEPTION, "Test", "TestClass", new JException("Pretend Exception"));
        }
    

        public static void main(String[] args)
        {
        JR.ignore(new TestRemoteLogUtil());
        }
    }
}

