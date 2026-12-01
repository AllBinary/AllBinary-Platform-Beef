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

    public class MyFontProcessor
    {
        public static MyFontProcessor instance;

        static this()
        {
            MyFontProcessor.instance = new MyFontProcessor();
        }

        public this()
        {
        }
    

        public static int32 defaultCharWidth(Font font)
        {
        return font.charWidth(((char16)'C'));
        }
    

        public static int32 defaultStringWidth(Font font, int32 size)
        {
        return MyFontProcessor.defaultCharWidth(font) * size;
        }
    

        public static MyFontProcessor getInstance()
        {
        return MyFontProcessor.instance;
        }
    

        public virtual void process(Graphics graphics)
        {
        }
    }
}

