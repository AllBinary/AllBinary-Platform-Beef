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

    public class ImmediateCommandFormInputProcessor : CommandFormInputProcessor
    {
        public TimeDelayHelper timeHelper;
        public GameCommandCanvas gameCommandCanvas;

        public void jfields_ImmediateCommandFormInputProcessor()
        {
            this.timeHelper = new TimeDelayHelper(25);
        }
    

        public this(BasicArrayList gameKeyEventList, int32 playerInputId, GameCommandCanvas gameCommandCanvas, ScrollSelectionForm form) : base(gameKeyEventList, playerInputId, gameCommandCanvas, form)
        {
            this.jfields_ImmediateCommandFormInputProcessor();
        
        this.gameCommandCanvas = gameCommandCanvas;
        }
    

        public override void onPressGameKeyEvent(GameKeyEvent gameKeyEvent)
        {
        {
            base.onPressGameKeyEvent(gameKeyEvent);
            if (this.timeHelper.isTimeTNT())
            {
                this.processInputList();
                this.gameCommandCanvas.repaintBehavior.onChangeRepaint(this.getCanvas());
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ON_PRESS_GAME_KEY, e);
        }
        }
    

        public override void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
        {
        {
            base.onDownGameKeyEvent(gameKeyEvent);
            if (this.timeHelper.isTimeTNT())
            {
                this.processInputList();
                this.gameCommandCanvas.repaintBehavior.onChangeRepaint(this.getCanvas());
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ON_DOWN_GAME_KEY, e);
        }
        }
    

        public override void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
        {
        {
            base.onUpGameKeyEvent(gameKeyEvent);
            if (this.timeHelper.isTimeTNT())
            {
                this.processInputList();
                this.gameCommandCanvas.repaintBehavior.onChangeRepaint(this.getCanvas());
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ON_UP_GAME_KEY, e);
        }
        }
    

        public override void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
        {
        {
            base.onMotionGestureEvent(motionGestureEvent);
            if (this.timeHelper.isTimeTNT())
            {
                this.processInputList();
                this.gameCommandCanvas.repaintBehavior.onChangeRepaint(this.getCanvas());
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMotionGestureEvent", e);
        }
        }
    }
}

