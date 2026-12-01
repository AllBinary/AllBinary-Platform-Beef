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

    public class OpenGLImageSpecificFactory
    {
        public bool updating;
        public static OpenGLImageSpecificFactory instance;

        static this()
        {
            OpenGLImageSpecificFactory.instance = new OpenGLImageSpecificFactory();
        }

        public this()
        {
            this.jfields_OpenGLImageSpecificFactory();
        }

        public void jfields_OpenGLImageSpecificFactory()
        {
            this.updating = false;
        }
    

        public static OpenGLImageSpecificFactory getInstance()
        {
        return OpenGLImageSpecificFactory.instance;
        }
    }
}

