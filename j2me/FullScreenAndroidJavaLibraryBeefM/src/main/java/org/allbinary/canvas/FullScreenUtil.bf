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
        }
    

        public void init(Canvas fullScreenInterface)
        {
        }
    

        public bool isScreenChange(bool isFullScreen)
        {
        return false;
        }
    

        public bool isScreenChangeCanvas(Canvas fullScreenInterface)
        {
        return this.isScreenChange(fullScreenInterface.isFullScreenMode());
        }
    }
}

