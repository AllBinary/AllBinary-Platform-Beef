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

    public class ScreenScavangerRobot
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;

        public void jfields_ScreenScavangerRobot()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_ScreenScavangerRobot();
        }
    

        public virtual BufferedImage[] getScreenAsBufferedImages()
        {
        this.logUtil.putF(this.commonStrings.START, this, "getScreenAsBufferedImages");
        Dimension dimScreenSize = Toolkit.getDefaultToolkit().getScreenSize();
        Rectangle rectScreenSize = new Rectangle(dimScreenSize);
        ABHashtable robotHashtable = InputRobotFactory.getInstance().get();
        BufferedImage[] bufferedImageArray = new BufferedImage[1];
        int32 index = 0;
        InputRobotInterface inputRobotInterface = ((InputRobotInterface)(Object)(robotHashtable.get("Java Robot")));
        bufferedImageArray[index] = inputRobotInterface.createScreenCapture(rectScreenSize);
        this.logUtil.putF("Finish", this, "getScreenAsBufferedImages");
        return bufferedImageArray;
        }
    }
}

