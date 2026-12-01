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

    public class FileUnamedUtil
    {
        public CommonSeps commonSeps;
        public static FileUnamedUtil instance;

        static this()
        {
            FileUnamedUtil.instance = new FileUnamedUtil();
        }

        public this()
        {
            this.jfields_FileUnamedUtil();
        }

        public void jfields_FileUnamedUtil()
        {
            this.commonSeps = CommonSeps.getInstance();
        }
    

        public static FileUnamedUtil getInstance()
        {
        return FileUnamedUtil.instance;
        }
    

        public virtual String process(String string_)
        {
        String simplifiedString = JString.toLowerCase(string_);
        simplifiedString = JString.replace(simplifiedString, this.commonSeps.SPACE, this.commonSeps.UNDERSCORE);
        simplifiedString = JString.replace(simplifiedString, this.commonSeps.DASH, this.commonSeps.UNDERSCORE);
        return simplifiedString;
        }
    }
}

