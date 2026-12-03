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

    public class FileWrapperUtil
    {

        public this()
        {
        }
    

        public static AbFile[] wrapFiles(Object[] files)
        {
        {
            AbFile[] abFileArray = new AbFile[((int32)files.Count)];
            for (int32 index = ((int32)files.Count) - 1; index >= 0; index--)
            {
                abFileArray[index] = new AbFile(((File)(Object)(files[index])));
            }
            return abFileArray;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putSE("Exception Wrapping Files", "FileWrapperUtil", "wrapFiles", e);
            return new AbFile[0];
        }
        }
    

        public static AbFile wrapFile(File file)
        {
        {
            return new AbFile(file);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putSE("Exception Wrapping File", "FileWrapperUtil", "wrapFile", e);
            return AbFile.NULL_FILE;
        }
        }
    }
}

