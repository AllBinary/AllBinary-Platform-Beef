// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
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

    public class TrackedStrings
    {
        public String TARGET_PATH_WINDOWS;
        public String TARGET_PATH_UNIX;
        public String HTML_TEMP;
        public String APPLICATION;
        public String APP;
        public String GIT_COMMAND;
        public String CHANGE_DIRECTORY_OPTION;
        public String LIST_FILES_COMMAND;
        public String ERROR_UNMATCH_OPTION;
        public String PATHSPEC_SEPARATOR;
        public String SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE;
        public static TrackedStrings instance;

        static this()
        {
            TrackedStrings.instance = new TrackedStrings();
        }

        public this()
        {
            this.jfields_TrackedStrings();
        }

        public void jfields_TrackedStrings()
        {
            this.TARGET_PATH_WINDOWS = "\\target\\";
            this.TARGET_PATH_UNIX = "/target/";
            this.HTML_TEMP = "HTMLTemp";
            this.APPLICATION = "Application";
            this.APP = "\\app";
            this.GIT_COMMAND = "git";
            this.CHANGE_DIRECTORY_OPTION = "-C";
            this.LIST_FILES_COMMAND = "ls-files";
            this.ERROR_UNMATCH_OPTION = "--error-unmatch";
            this.PATHSPEC_SEPARATOR = "--";
            this.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = "-z";
        }
    

        public static TrackedStrings getInstance()
        {
        return TrackedStrings.instance;
        }
    }
}

