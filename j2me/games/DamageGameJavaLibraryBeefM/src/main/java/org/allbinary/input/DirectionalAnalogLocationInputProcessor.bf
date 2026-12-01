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

    public class DirectionalAnalogLocationInputProcessor : AnalogLocationInputProcessor, GameKeyEventSourceInterface
    {
        public LogUtil logUtil;
        public GameInputProcessor[] inputProcessorArray;
        public GameKeyFactory gameKeyFactory;
        public GameKeyEvent leftGameKeyEvent;
        public GameKeyEvent rightGameKeyEvent;
        public GameKeyEvent upGameKeyEvent;
        public GameKeyEvent downGameKeyEvent;
        public GameKeyEvent leftTriggerGameKeyEvent;
        public GameKeyEvent rightTriggerGameKeyEvent;

        public void jfields_DirectionalAnalogLocationInputProcessor()
        {
            this.logUtil = LogUtil.getInstance();
            this.gameKeyFactory = GameKeyFactory.getInstance();
            this.leftGameKeyEvent = GameKeyEvent.NONE;
            this.rightGameKeyEvent = GameKeyEvent.NONE;
            this.upGameKeyEvent = GameKeyEvent.NONE;
            this.downGameKeyEvent = GameKeyEvent.NONE;
            this.leftTriggerGameKeyEvent = GameKeyEvent.NONE;
            this.rightTriggerGameKeyEvent = GameKeyEvent.NONE;
        }
    

        public this(GameInputProcessor[] inputProcessorArray)
        {
            this.jfields_DirectionalAnalogLocationInputProcessor();
        this.inputProcessorArray = inputProcessorArray;
        {
            this.leftGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.LEFT);
            this.rightGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.RIGHT);
            this.upGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.UP);
            this.downGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.DOWN);
            this.leftTriggerGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.KEY_NUM0);
            this.rightTriggerGameKeyEvent = GameKeyEventFactory.getInstance().getInstanceForInput(this, this.gameKeyFactory.KEY_NUM5);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
        }
    

        public override void process(AllBinaryLayerManager allbinaryLayerManager, AnalogLocationInput analogLocationInput)
        {
        {
            CustomGPoint customGPoint = null;
            customGPoint = analogLocationInput.getCustomGPoint();
            int32 x = customGPoint.getX();
            int32 y = customGPoint.getY();
            int32 leftTrigger = analogLocationInput.getLeftTrigger();
            int32 rightTrigger = analogLocationInput.getRightTrigger();
            if (x < 0)
            {
                this.inputProcessorArray[this.leftGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.leftGameKeyEvent, x);
            }
            else if (x > 0)
            {
                this.inputProcessorArray[this.rightGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.rightGameKeyEvent, x);
            }
            if (y < 0)
            {
                this.inputProcessorArray[this.downGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.downGameKeyEvent, y);
            }
            else if (y > 0)
            {
                this.inputProcessorArray[this.upGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.upGameKeyEvent, y);
            }
            if (leftTrigger > 0)
            {
                this.inputProcessorArray[this.leftTriggerGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.leftTriggerGameKeyEvent, leftTrigger);
            }
            if (rightTrigger > 0)
            {
                this.inputProcessorArray[this.rightTriggerGameKeyEvent.getKey()].processAnalog(allbinaryLayerManager, this.rightTriggerGameKeyEvent, rightTrigger);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put("Unable to process analog input", this, commonStrings.PROCESS, e);
        }
        }
    

        public virtual int32 getSourceId()
        {
        return 0;
        }
    }
}

