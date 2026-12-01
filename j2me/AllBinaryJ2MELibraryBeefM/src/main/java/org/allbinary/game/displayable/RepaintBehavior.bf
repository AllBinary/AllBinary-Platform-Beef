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

    public class RepaintBehavior
    {
        public LogUtil logUtil;
        public String NAME;
        public static RepaintBehavior instance;

        static this()
        {
            RepaintBehavior.instance = new RepaintBehavior();
        }

        public this()
        {
            this.jfields_RepaintBehavior();
        }

        public void jfields_RepaintBehavior()
        {
            this.logUtil = LogUtil.getInstance();
            this.NAME = "RepaintBehavior";
        }
    

        public static RepaintBehavior getInstance()
        {
        return RepaintBehavior.instance;
        }
    

        public virtual void repaint(Canvas canvas)
        {
        }
    

        public virtual void onChangeRepaint(Canvas canvas)
        {
        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(openGLFeatureFactory.OPENGL))
        {
            DisplayInfoSingleton.getInstance().process();
        }
        else
        {
            Thread thread = new Thread(new RepaintRunnable(canvas), this.NAME);
            thread.start();
        }
        }
    }
}

