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

    public class FileData
    {
        public String NAME;
        public String ISFILE;
        public String ISDIRECTORY;
        public String ISHIDDEN;
        public String ISABSOLUTE;
        public String ROOT_NAME;
        public String PATH;
        public String ABSOLUTE_PATH;
        public String CANONICAL_PATH;
        public String PARENT;
        public int32 MINLEN;
        public int32 MAXLEN;
        public int32 MAXIMAGEFILESIZE;
        public int32 MINIMAGEFILESIZE;
        public int32 MAXDOWNLOADABLEFILESIZE;
        public int32 MINDOWNLOADABLEFILESIZE;
        public static FileData instance;

        static this()
        {
            FileData.instance = new FileData();
        }

        public void jfields_FileData()
        {
            this.NAME = "FILE_NAME";
            this.ISFILE = "FILE_ISFILE";
            this.ISDIRECTORY = "FILE_ISDIRECTORY";
            this.ISHIDDEN = "FILE_ISHIDDEN";
            this.ISABSOLUTE = "FILE_ISABSOLUTE";
            this.ROOT_NAME = "FILE_ROOT_NAME";
            this.PATH = "FILE_PATH";
            this.ABSOLUTE_PATH = "FILE_ABSOLUTE_PATH";
            this.CANONICAL_PATH = "FILE_CANONICAL_PATH";
            this.PARENT = "FILE_PARENT";
            this.MINLEN = 1;
            this.MAXLEN = 120;
            this.MAXIMAGEFILESIZE = 1048576;
            this.MINIMAGEFILESIZE = 32;
            this.MAXDOWNLOADABLEFILESIZE = 1048576 * 20;
            this.MINDOWNLOADABLEFILESIZE = 1;
        }
    

        public static FileData getInstance()
        {
        return FileData.instance;
        }
    

        public this()
        {
            this.jfields_FileData();
        }
    }
}

