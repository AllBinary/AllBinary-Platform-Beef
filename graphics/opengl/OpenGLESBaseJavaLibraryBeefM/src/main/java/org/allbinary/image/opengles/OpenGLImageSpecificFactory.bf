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
        public OpenGLImageFactory imageFactory;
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
            this.imageFactory = OpenGLImageFactory.NULL_OPENGL_IMAGE_FACTORY;
            this.updating = false;
        }
    

        public static OpenGLImageSpecificFactory getInstance()
        {
        return OpenGLImageSpecificFactory.instance;
        }
    

        public virtual void setImageFactory(OpenGLImageFactory imageFactory)
        {
        this.imageFactory = imageFactory;
        PreLogUtil.put(JR.toString(new StringMaker().append_("Selected Image Factory: ").append_(StringUtil.getInstance().toString(this.imageFactory))), this, "setImageFactory");
        }
    

        public virtual OpenGLImageFactory getImageFactory()
        {
        return this.imageFactory;
        }
    }
}

