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

    public class AlwaysRepaintBehavior : RepaintBehavior
    {
        public String NAME;
        public static AlwaysRepaintBehavior instanceC;

        static this()
        {
            AlwaysRepaintBehavior.instanceC = new AlwaysRepaintBehavior();
        }

        public this()
        {
            this.jfields_AlwaysRepaintBehavior();
        }

        public void jfields_AlwaysRepaintBehavior()
        {
            this.NAME = "AlwaysRepaintBehavior";
        }
    

        public static AlwaysRepaintBehavior getInstance()
        {
        return AlwaysRepaintBehavior.instanceC;
        }
    

        public override void repaint(Canvas canvas)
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
    

        public override void onChangeRepaint(Canvas canvas)
        {
        }
    }
}

