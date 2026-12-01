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

    public class AbFileInputStream : FileInputStream
    {
    

        public this(String name) : base(name)
        {
        
        }
    

        public static AbFileInputStream createFromAbFile(AbFile file)
        {
        return new AbFileInputStream(AbFileNativeUtil.get(file).getPath());
        }
    

        public static AbFileInputStream createFromFile(File file)
        {
        return new AbFileInputStream(file.getPath());
        }
    }
}

