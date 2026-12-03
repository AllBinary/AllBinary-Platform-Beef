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

    public class FullScreenUtil
    {
        public static FullScreenUtil instance;

        static this()
        {
            FullScreenUtil.instance = new FullScreenUtil();
        }

        public this()
        {
        }
    

        public static FullScreenUtil getInstance()
        {
        return FullScreenUtil.instance;
        }
    

        public void initOnRun(Canvas fullScreenInterface, CommandListener commandListener)
        {
        (((RunnableCanvas)(Object)(fullScreenInterface))).waitOnNotify(0);
        if (commandListener != null)
        {
            this.init(fullScreenInterface);
        }
        }
    

        public void init(Canvas fullScreenInterface)
        {
        MainFeatureFactory mainFeatureFactory = MainFeatureFactory.getInstance();
        Features features = Features.getInstance();
        if (features.isFeature(mainFeatureFactory.FULL_SCREEN))
        {
            fullScreenInterface.setFullScreenMode(true);
        }
        else
        {
            fullScreenInterface.setFullScreenMode(false);
        }
        }
    

        public bool isScreenChange(bool isFullScreen)
        {
        MainFeatureFactory mainFeatureFactory = MainFeatureFactory.getInstance();
        Features features = Features.getInstance();
        if (features.isFeature(mainFeatureFactory.FULL_SCREEN) != isFullScreen)
        {
            return true;
        }
        return false;
        }
    

        public bool isScreenChangeCanvas(Canvas fullScreenInterface)
        {
        return this.isScreenChange(fullScreenInterface.isFullScreenMode());
        }
    }
}

