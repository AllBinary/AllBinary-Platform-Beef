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

    public class OpenGLESImageExclusionUtil
    {
        public BasicArrayList list;
        public static OpenGLESImageExclusionUtil instance;

        static this()
        {
            OpenGLESImageExclusionUtil.instance = new OpenGLESImageExclusionUtil();
        }

        public this()
        {
            this.jfields_OpenGLESImageExclusionUtil();
        }

        public void jfields_OpenGLESImageExclusionUtil()
        {
            this.list = new BasicArrayListD();
        }
    

        public static OpenGLESImageExclusionUtil getInstance()
        {
        return OpenGLESImageExclusionUtil.instance;
        }
    

        public virtual bool isCustomScaling(Image image)
        {
        return false;
        }
    }
}

