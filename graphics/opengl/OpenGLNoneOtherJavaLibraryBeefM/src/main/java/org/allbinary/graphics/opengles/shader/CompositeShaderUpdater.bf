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

    public class CompositeShaderUpdater : ShaderUpdater
    {
        public CommonSeps commonSeps;
        public static CompositeShaderUpdater instanceC;

        static this()
        {
            CompositeShaderUpdater.instanceC = new CompositeShaderUpdater(StringUtil.getInstance().getArrayInstance(), StringUtil.getInstance().getArrayInstance(), StringUtil.getInstance().getArrayInstance(), NullUtil.getInstance().NULL_INT_ARRAY);
        }

        public void jfields_CompositeShaderUpdater()
        {
            this.commonSeps = CommonSeps.getInstance();
        }
    

        public static CompositeShaderUpdater getInstance()
        {
        return CompositeShaderUpdater.instanceC;
        }
    

        public this(String[] uniformBlockArray, String[] uniformArray, String[] attributeArray, int32[] attributeHandleArray)
        {
            this.jfields_CompositeShaderUpdater();
        }
    

        public virtual void onSurfaceCreated(GL10 gl, EGLConfig eglConfig, int32 programHandle)
        {
        }
    

        public virtual void onSurfaceDestroyed(GL10 gl)
        {
        }
    }
}

