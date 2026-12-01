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

    public class RendererStateFactory
    {
        public bool loaded;
        public bool surfaceChanged;
        public static RendererStateFactory instance;

        static this()
        {
            RendererStateFactory.instance = new RendererStateFactory();
        }

        public this()
        {
            this.jfields_RendererStateFactory();
        }

        public void jfields_RendererStateFactory()
        {
            this.loaded = false;
            this.surfaceChanged = false;
        }
    

        public static RendererStateFactory getInstance()
        {
        return RendererStateFactory.instance;
        }
    

        public virtual void setLoaded(bool loaded)
        {
        this.loaded = loaded;
        }
    

        public virtual bool isLoaded()
        {
        return this.loaded;
        }
    

        public virtual void setSurfaceChanged(bool initialized)
        {
        this.surfaceChanged = initialized;
        }
    

        public virtual bool isSurfaceChanged()
        {
        return this.surfaceChanged;
        }
    }
}

