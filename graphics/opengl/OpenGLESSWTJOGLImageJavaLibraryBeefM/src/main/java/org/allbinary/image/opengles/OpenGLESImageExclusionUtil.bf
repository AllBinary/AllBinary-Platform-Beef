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
        public String EXCLUSION;
        public BasicArrayList list;
        public static OpenGLESImageExclusionUtil instance;

        static this()
        {
            OpenGLESImageExclusionUtil.instance = new OpenGLESImageExclusionUtil();
        }

        public void jfields_OpenGLESImageExclusionUtil()
        {
            this.EXCLUSION = "font";
            this.list = new BasicArrayListD();
        }
    

        public static OpenGLESImageExclusionUtil getInstance()
        {
        return OpenGLESImageExclusionUtil.instance;
        }
    

        public this()
        {
            this.jfields_OpenGLESImageExclusionUtil();
        }
    

        public virtual bool isCustomScaling(Image image)
        {
        String imageName = image.getName();
        bool isNormalScaling = (this.list.size() == 0) || JString.startsWith(imageName, this.EXCLUSION);
        if (isNormalScaling)
        {
            return false;
        }
        else
        {
            int32 size = this.list.size();
            String name = null;
            for (int32 index = 0; index < size; index++)
            {
                name = ((String)(Object)(this.list.get(index)));
                if (JString.startsWith(imageName, name))
                {
                    isNormalScaling = true;
                }
            }
        }
        if (isNormalScaling)
        {
            return false;
        }
        else
        {
            return true;
        }
        }
    }
}

