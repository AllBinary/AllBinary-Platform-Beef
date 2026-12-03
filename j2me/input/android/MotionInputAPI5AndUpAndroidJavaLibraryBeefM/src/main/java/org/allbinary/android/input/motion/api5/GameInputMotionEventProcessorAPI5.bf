// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2009 AllBinary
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

    public class GameInputMotionEventProcessorAPI5 : BaseGameInputMotionEventProcessor
    {
        public LogUtil logUtil;
        public DisplayInfoSingleton displayInfo;
        public MotionRecognizer[] motionRecognizerArray;
        public int32 TOTAL_MINUS_ONE;
        public static Object instance;

        static this()
        {
            GameInputMotionEventProcessorAPI5.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_GameInputMotionEventProcessorAPI5()
        {
            this.logUtil = LogUtil.getInstance();
            this.displayInfo = DisplayInfoSingleton.getInstance();
        }
    

        public static GameInputMotionEventProcessorAPI5 getInstance()
        {
        if (JR.same(GameInputMotionEventProcessorAPI5.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            GameInputMotionEventProcessorAPI5.instance = new GameInputMotionEventProcessorAPI5();
        }
        return ((GameInputMotionEventProcessorAPI5)(Object)(GameInputMotionEventProcessorAPI5.instance));
        }
    

        public this()
        {
            this.jfields_GameInputMotionEventProcessorAPI5();
        int32 size = GameInputMotionInfoAPI5.getInstance().MAX_POINTERS;
        this.motionRecognizerArray = new AllMotionRecognizer[size];
        this.TOTAL_MINUS_ONE = size;
        for (int32 index = 0; index < size; index++)
        {
            this.motionRecognizerArray[index] = new AllMotionRecognizer();
        }
        }
    

        public bool isValid(int32 pointerId)
        {
        if (pointerId > this.TOTAL_MINUS_ONE)
        {
            String message = "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: ";
            ForcedLogUtil.log(JR.cat(JR.str(message), JR.str(pointerId)), this);
            return false;
        }
        else
        {
            return true;
        }
        }
    

        public override void process(MotionEvent motionEvent)
        {
        {
            int32 action = motionEvent.getAction();
            int32 total = ((int32)this.motionRecognizerArray.Count);
            if (total > motionEvent.getPointerCount())
            {
                total = motionEvent.getPointerCount();
            }
            else
            {
                String message = "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): ";
                ForcedLogUtil.log(JR.cat(JR.str(message), JR.str(motionEvent.getPointerCount())), this);
            }
            int32 totalMinusOne = total - 1;
            if (action == MotionEvent.ACTION_DOWN)
            {
                for (int32 pointerIndex = totalMinusOne; pointerIndex >= 0; pointerIndex--)
                {
                    int32 pointerId = motionEvent.getPointerId(pointerIndex);
                    if (this.isValid(pointerId))
                    {
                        ScalableListener scalableListener = this.displayInfo.getScalableListener();
                        int32 x = ((int32)(((motionEvent.getX(pointerIndex) - this.displayInfo.getLeft()) / scalableListener.getRatio(this.displayInfo.getRatio()))));
                        int32 y = ((int32)(((motionEvent.getY(pointerIndex) - this.displayInfo.getTop()) / scalableListener.getRatio(this.displayInfo.getRatio()))));
                        this.motionRecognizerArray[pointerId].processStartMotionEvent(x, y, motionEvent.getDeviceId(), 0);
                    }
                }
            }
            else if ((action == MotionEvent.ACTION_UP) || (action == MotionEvent.ACTION_CANCEL))
            {
                for (int32 pointerIndex = totalMinusOne; pointerIndex >= 0; pointerIndex--)
                {
                    int32 pointerId = motionEvent.getPointerId(pointerIndex);
                    if (this.isValid(pointerId))
                    {
                        ScalableListener scalableListener = this.displayInfo.getScalableListener();
                        int32 x = ((int32)(((motionEvent.getX(pointerIndex) - this.displayInfo.getLeft()) / scalableListener.getRatio(this.displayInfo.getRatio()))));
                        int32 y = ((int32)(((motionEvent.getY(pointerIndex) - this.displayInfo.getTop()) / scalableListener.getRatio(this.displayInfo.getRatio()))));
                        this.motionRecognizerArray[pointerId].processEndMotionEvent(x, y, motionEvent.getDeviceId(), 0);
                    }
                }
            }
            else if (action == MotionEvent.ACTION_MOVE)
            {
                for (int32 pointerIndex = totalMinusOne; pointerIndex >= 0; pointerIndex--)
                {
                    int32 pointerId = motionEvent.getPointerId(pointerIndex);
                    if (this.isValid(pointerId))
                    {
                        ScalableListener scalableListener = this.displayInfo.getScalableListener();
                        int32 x = ((int32)(((motionEvent.getX(pointerIndex) - this.displayInfo.getLeft()) / scalableListener.getRatio(this.displayInfo.getRatio()))));
                        int32 y = ((int32)(((motionEvent.getY(pointerIndex) - this.displayInfo.getTop()) / scalableListener.getRatio(this.displayInfo.getRatio()))));
                        this.motionRecognizerArray[pointerId].processDraggedMotionEvent(x, y, motionEvent.getDeviceId(), 0);
                    }
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
        }
    }
}

