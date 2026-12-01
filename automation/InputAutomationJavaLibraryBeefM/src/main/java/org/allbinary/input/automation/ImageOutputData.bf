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

    public class ImageOutputData
    {
        public static String SAVE_PATH;

        static this()
        {
            ImageOutputData.SAVE_PATH = JR.toString(new StringMaker().append_(JSystem.getProperty("user.dir")).appendchar(FilePathData.getInstance().SEPARATORCHAR).append_("saves").appendchar(FilePathData.getInstance().SEPARATORCHAR));
        }
    

        public this()
        {
        }
    }
}

