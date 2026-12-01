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

    public class InitInfo2
    {
        public Directory directory;
        public static InitInfo2 instance;

        static this()
        {
            InitInfo2.instance = new InitInfo2();
        }

        public this()
        {
            this.jfields_InitInfo2();
        }

        public void jfields_InitInfo2()
        {
            this.directory = Directory.getInstance();
        }
    

        public static InitInfo2 getInstance()
        {
        return InitInfo2.instance;
        }
    

        public virtual bool isTestHtmlPathValid(AbPath value)
        {
        return this.directory.create(value);
        }
    

        public virtual bool isMainPathValid(AbPath value)
        {
        return this.directory.create(value);
        }
    }
}

