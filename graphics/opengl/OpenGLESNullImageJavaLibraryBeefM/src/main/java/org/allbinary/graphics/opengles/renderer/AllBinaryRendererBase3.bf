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

    public class AllBinaryRendererBase3
    {
        public BasicArrayList list;

        public this()
        {
            this.jfields_AllBinaryRendererBase3();
        }

        public void jfields_AllBinaryRendererBase3()
        {
            this.list = new BasicArrayListD();
        }
    

        public virtual void update(GL10 gl)
        {
        while (this.list.size() > 0)
        {
            OpenGLESImage openGLESImage = ((OpenGLESImage)(Object)(this.list.removeAt(0)));
            if (openGLESImage != null)
            {
                openGLESImage.set(gl);
            }
        }
        }
    

        public virtual void add(Image image)
        {
        this.list.add(image);
        }
    }
}

