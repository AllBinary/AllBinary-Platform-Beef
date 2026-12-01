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

    public class SWTJOGLProcessor : Runnable
    {
        public GLHolder glHolder;
        public static SWTJOGLProcessor instance;

        static this()
        {
            SWTJOGLProcessor.instance = new SWTJOGLProcessor();
        }

        public this()
        {
            this.jfields_SWTJOGLProcessor();
        }

        public void jfields_SWTJOGLProcessor()
        {
            this.glHolder = new SWTJOGLProcessor_jAnon1(this);
        }
    

        public static SWTJOGLProcessor getInstance()
        {
        return SWTJOGLProcessor.instance;
        }
    

        public virtual void init(Object display, Object comp)
        {
        }
    

        public virtual bool isHolderCreated()
        {
        return this.glHolder.isCreated;
        }
    

        public virtual void setRenderer(Object renderer)
        {
        }
    

        public virtual bool isJOGL()
        {
        return false;
        }
    

        public virtual void createSurface()
        {
        }
    

        public virtual void onSurfaceCreated()
        {
        }
    

        public virtual void onSurfaceChangedForEvent(Object event)
        {
        }
    

        public virtual void onSurfaceChanged()
        {
        }
    

        public virtual void onSurfaceChangedWH(int32 width, int32 height)
        {
        }
    

        public virtual void addListener()
        {
        }
    

        public virtual void addListeners(MIDlet midlet)
        {
        }
    

        public virtual void run()
        {
        }
    

        public virtual void clear()
        {
        }
    

        public virtual void setCustom(int32 width, int32 height, float ratio)
        {
        }
    

        public virtual void setRatioProcessor(RatioProcessor ratioProcessor)
        {
        }
    

        public virtual int32 charWidth(Font font, char16 ch)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 charsWidth(Font font, char16[] ch, int32 offset, int32 length)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 stringWidth(Font font, String str)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 substringWidth(Font font, String str, int32 offset, int32 len)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }

    public class SWTJOGLProcessor_jAnon1 : GLHolder
    {
        public SWTJOGLProcessor jouter;

        public this(SWTJOGLProcessor jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void run(Object renderer)
        {
        }
    }
}

