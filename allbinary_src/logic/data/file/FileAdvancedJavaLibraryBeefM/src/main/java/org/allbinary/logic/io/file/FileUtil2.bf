// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class FileUtil2
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public StreamUtil streamUtil;
        public static FileUtil2 instance;

        static this()
        {
            FileUtil2.instance = new FileUtil2();
        }

        public void jfields_FileUtil2()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.streamUtil = StreamUtil.getInstance();
        }
    

        public static FileUtil2 getInstance()
        {
        return FileUtil2.instance;
        }
    

        public this()
        {
            this.jfields_FileUtil2();
        }
    

        public virtual BasicArrayList loadFileAsList(AbFile file, int32 max, int8[] byteArray1)
        {
        AbFileInputStream inputStream = null;
        {
            inputStream = AbFileInputStream.createFromAbFile(file);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD, e);
        }
        return SimpleFileUtil.getInstance().loadFileAsList(inputStream, max, byteArray1);
        }
    }
}

