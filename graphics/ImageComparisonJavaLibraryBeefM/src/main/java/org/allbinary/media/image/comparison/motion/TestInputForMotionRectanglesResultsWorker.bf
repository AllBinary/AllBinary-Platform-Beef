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

    public class TestInputForMotionRectanglesResultsWorker : MotionRectanglesResultsListener
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public int64 index;
        public bool running;
        public BasicArrayList motionRectanglesVector;

        public void jfields_TestInputForMotionRectanglesResultsWorker()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_TestInputForMotionRectanglesResultsWorker();
        this.motionRectanglesVector = new BasicArrayListD();
        }
    

        public virtual BasicArrayList getMotionRectanglesVector()
        {
        return this.motionRectanglesVector;
        }
    

        public virtual void onMotionRectanglesImageComparisonResultsEvent(MotionRectanglesResultsEvent motionRectanglesImageComparisonResultsEvent)
        {
        this.getMotionRectanglesVector().add(motionRectanglesImageComparisonResultsEvent.getMotionRectangles());
        this.run();
        }
    

        public virtual void onEvent(AllBinaryEventObject allBinaryEventObject)
        {
        this.onMotionRectanglesImageComparisonResultsEvent(((MotionRectanglesResultsEvent)(Object)(allBinaryEventObject)));
        }
    

        public virtual bool isRunning()
        {
        return this.running;
        }
    

        public virtual void setRunning(bool running)
        {
        this.running = running;
        }
    

        public virtual void run()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning(true);
            TimeDelayHelper timeHelper = new TimeDelayHelper(1000);
            timeHelper.setStartTimeTNT();
            MotionRectangles motionRectangles = ((MotionRectangles)(Object)(this.getMotionRectanglesVector().get(0)));
            BasicArrayList motionRectangleVector = motionRectangles.getVector();
            if (motionRectangleVector.size() > 0)
            {
                Rectangle rectangle = ((Rectangle)(Object)(motionRectangleVector.get(0)));
                ABHashtable robotHashtable = InputRobotFactory.getInstance().get();
                Object[] inputTypeNameArray = robotHashtable.keySet().toArray();
                int32 size = ((int32)inputTypeNameArray.Count);
                for (int32 index = 0; index < size; index++)
                {
                    String inputTypeNameString = ((String)(Object)(inputTypeNameArray[index]));
                    InputRobotInterface inputRobotInterface = ((InputRobotInterface)(Object)(robotHashtable.get(inputTypeNameString)));
                    inputRobotInterface.mouseMoveToTarget(rectangle);
                    if (JString.compareTo(inputRobotInterface.getName(), TempInputRobotNames.DX_NAME) == 0)
                    {
                        inputRobotInterface.mousePress(InputEvent.BUTTON1_MASK);
                        Thread.sleep(300);
                        inputRobotInterface.mouseRelease(InputEvent.BUTTON1_MASK);
                        inputRobotInterface.mousePress(InputEvent.BUTTON2_MASK);
                        Thread.sleep(300);
                        inputRobotInterface.mouseRelease(InputEvent.BUTTON2_MASK);
                        inputRobotInterface.mousePress(InputEvent.BUTTON3_MASK);
                        Thread.sleep(300);
                        inputRobotInterface.mouseRelease(InputEvent.BUTTON3_MASK);
                        inputRobotInterface.keyPress(KeyEvent.VK_1);
                        Thread.sleep(300);
                        inputRobotInterface.keyRelease(KeyEvent.VK_1);
                        inputRobotInterface.keyPress(KeyEvent.VK_2);
                        Thread.sleep(300);
                        inputRobotInterface.keyRelease(KeyEvent.VK_2);
                        inputRobotInterface.keyPress(KeyEvent.VK_3);
                        Thread.sleep(300);
                        inputRobotInterface.keyRelease(KeyEvent.VK_3);
                        inputRobotInterface.keyPress(KeyEvent.VK_4);
                        Thread.sleep(300);
                        inputRobotInterface.keyRelease(KeyEvent.VK_4);
                        inputRobotInterface.keyPress(KeyEvent.VK_F1);
                        Thread.sleep(300);
                        inputRobotInterface.keyRelease(KeyEvent.VK_F1);
                    }
                }
            }
            this.index++;
            this.getMotionRectanglesVector().remove(motionRectangles);
            this.logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().ELAPSED), JR.str(timeHelper.getElapsedTNT())), this, this.commonStrings.RUN);
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.RUN);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
        }
    }
}

