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

    public class SpecialMessageUtil
    {
        public static SpecialMessageUtil SINGLETON;

        static this()
        {
            SpecialMessageUtil.SINGLETON = new SpecialMessageUtil();
        }

        public this()
        {
        }
    

        public static SpecialMessageUtil getInstance()
        {
        return SpecialMessageUtil.SINGLETON;
        }
    

        public virtual String get()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(Memory.getInfo());
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_(JR.toString(GameStatisticsFactory.getInstance()));
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_(" Option: ");
        if (Features.getInstance().isDefault(OpenGLFeatureFactory.getInstance().OPENGL_AUTO_SELECT))
        {
            stringBuffer.append_(OpenGLFeatureFactory.getInstance().OPENGL_AUTO_SELECT.getName());
        }
        else
        {
            stringBuffer.append_(OpenGLFeatureFactory.getInstance().OPENGL_MINIMUM.getName());
        }
        return JR.toString(stringBuffer);
        }
    }
}

