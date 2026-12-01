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

    public class GameCanvasPauseRunnable : GameRunnable
    {
        public LogUtil logUtil;
        public AllBinaryGameCanvas allBinaryGameCanvas;

        public void jfields_GameCanvasPauseRunnable()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(AllBinaryGameCanvas allBinaryGameCanvas)
        {
            this.jfields_GameCanvasPauseRunnable();
        this.allBinaryGameCanvas = allBinaryGameCanvas;
        }
    

        public override void run()
        {
        }
    

        public override void processLoopSleep()
        {
        {
            Features features = Features.getInstance();
            bool isOpenGL = features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL);
            if (isOpenGL)
            {
                this.allBinaryGameCanvas.processSleep();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
        }
    }
}

