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

    public class FilePathData
    {
        public char16 SEPARATORCHAR;
        public String PATH_START;
        public static FilePathData instance;

        static this()
        {
            FilePathData.instance = new FilePathData();
        }

        public void jfields_FilePathData()
        {
            this.SEPARATORCHAR = File.separatorChar;
            this.PATH_START = File.separator;
        }
    

        public static FilePathData getInstance()
        {
        return FilePathData.instance;
        }
    

        public this()
        {
            this.jfields_FilePathData();
        if (File.separatorChar == ((char16)'\\'))
        {
            this.PATH_START = JR.cat(JR.str(File.separator), JR.str(File.separator));
        }
        }
    }
}

