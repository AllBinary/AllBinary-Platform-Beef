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

    public class TagStrings
    {
        public String DO_START_TAG;
        public static TagStrings instance;

        static this()
        {
            TagStrings.instance = new TagStrings();
        }

        public this()
        {
            this.jfields_TagStrings();
        }

        public void jfields_TagStrings()
        {
            this.DO_START_TAG = "doStartTag";
        }
    

        public static TagStrings getInstance()
        {
        return TagStrings.instance;
        }
    }
}

