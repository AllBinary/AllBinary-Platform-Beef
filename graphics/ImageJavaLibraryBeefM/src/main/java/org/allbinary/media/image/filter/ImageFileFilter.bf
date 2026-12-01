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

    public class ImageFileFilter : FileFilter
    {

        public this()
        {
        }
    

        public virtual bool accept(File f)
        {
        if (f.isDirectory())
        {
            return true;
        }
        String s = f.getName();
        int32 i = JString.lastIndexOf(s, (int32)(((char16)'.')));
        if ((i > 0) && (i < (JString.length(s) - 1)))
        {
            String ext = JString.toLowerCase(JString.substring(s, i + 1));
            if (JString.equals(ext, "jpg") || JString.equals(ext, "jpeg"))
            {
                return true;
            }
        }
        return false;
        }
    

        public virtual String getDescription()
        {
        return "Accepts .jpg and .jpeg files";
        }
    }
}

