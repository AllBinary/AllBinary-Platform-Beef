// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class PostGameCommandFactory
    {
        public static PostGameCommandFactory instance;

        static this()
        {
            PostGameCommandFactory.instance = new PostGameCommandFactory();
        }

        public this()
        {
        }
    

        public static PostGameCommandFactory getInstance()
        {
        return PostGameCommandFactory.instance;
        }
    

        public virtual void addCommands(MyCanvas canvas)
        {
        MultiPlayerGameFeatureFactory.getInstance().addCommands(canvas);
        }
    }
}

