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

    public class TouchButtonsPaintableComposite : ProcessPaintable, CompleteMotionGestureInputEventListenerInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public InputMappingInterface inputMappingInterface;
        public TouchButtonsMappingPaintable touchButtonsPaintable;
        public TimeDelayHelper timeHelper;
        public bool released;
        public String METHOD_NAME;
        public String RELEASE;
        public String FAST_REPEAT;
        public String IGNORE;

        public void jfields_TouchButtonsPaintableComposite()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.timeHelper = new TimeDelayHelper(250);
            this.released = true;
            this.METHOD_NAME = "onCompleteMotionGestureInputEvent";
            this.RELEASE = "Ignoring: MotionGestureInput Release";
            this.FAST_REPEAT = "Ignoring: MotionGestureInput Repeated To Quickly";
            this.IGNORE = "Ignoring: Until Released";
        }
    

        public this(InputMappingInterface inputMappingInterface, BasicColor basicColor)
        {
            this.jfields_TouchButtonsPaintableComposite();
        this.inputMappingInterface = inputMappingInterface;
        CompleteMotionGestureInputEventHandler.getInstance().addListenerInterface(this);
        this.touchButtonsPaintable = new TouchButtonsMappingPaintable(basicColor);
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onCompleteMotionGestureInputEvent(CompleteMotionGestureInputEvent completeMotionGestureInputEvent)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "onCompleteMotionGestureInputEvent");
            TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
            GameKeyCompleteMotionGestureInputEvent gameKeyCompleteMotionGestureInputEvent = ((GameKeyCompleteMotionGestureInputEvent)(Object)(completeMotionGestureInputEvent));
            GameKey gameKey = gameKeyCompleteMotionGestureInputEvent.getGameKey();
            MotionGestureInput motionGestureInput = completeMotionGestureInputEvent.getMotionGestureInput();
            if (JR.same(motionGestureInput, touchMotionGestureFactory.RELEASED))
            {
                this.logUtil.putF(this.RELEASE, this, this.METHOD_NAME);
                this.released = true;
                return;
            }
            if ((JR.same(motionGestureInput, TouchMotionGestureFactory.getInstance().NO_MOTION)) && (!(this.timeHelper.isTimeTNT())))
            {
                this.logUtil.putF(this.FAST_REPEAT, this, this.METHOD_NAME);
                return;
            }
            if (!(this.released))
            {
                this.logUtil.putF(this.IGNORE, this, this.METHOD_NAME);
                return;
            }
            this.released = false;
            this.logUtil.putF(JR.toString(new StringMaker().append_("GameKey: ").append_(StringUtil.getInstance().toString(gameKey)).append_(" MotionGestureInput: ").append_(StringUtil.getInstance().toString(motionGestureInput))), this, this.METHOD_NAME);
            this.inputMappingInterface.processInputMapping(gameKey, motionGestureInput);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.METHOD_NAME, e);
        }
        }
    

        public override void process()
        {
        CompleteMotionGestureInputEventHandler.getInstance().removeListener(this);
        }
    }
}

