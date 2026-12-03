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

    public class PopupMenuInputProcessor : BasicMenuInputProcessor
    {
        public RectangleCollisionUtil rectangleCollisionUtil;
        public int32 CLICK_DELAY;
        public TimeDelayHelper clickTimeHelper;
        public Rectangle rectangle;

        public void jfields_PopupMenuInputProcessor()
        {
            this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
            this.CLICK_DELAY = 120;
            this.clickTimeHelper = new TimeDelayHelper(this.CLICK_DELAY);
        }
    

        public this(BasicArrayList gameKeyEventList, int32 playerInputId, MyCanvas gameCanvas, Rectangle rectangle) : base(gameKeyEventList, playerInputId, gameCanvas)
        {
            this.jfields_PopupMenuInputProcessor();
        
        this.rectangle = rectangle;
        }
    

        public virtual void init(Rectangle rectangle)
        {
        this.rectangle = rectangle;
        }
    

        public virtual int32 processInput(int32 key)
        {
        if (key == Canvas.KEY_STAR)
        {
            AllBinaryGameCanvas gameCanvas = ((AllBinaryGameCanvas)(Object)(this.getCanvas()));
            gameCanvas.toggleMenu();
            return 1;
        }
        return 0;
        }
    

        public override int32 processInputList()
        {
        {
            int32 motionInputsIndex = this.processMotionInputs();
            BasicArrayList list = this.getGameKeyEventList();
            int32 size = list.size();
            int32 key = 0;
            GameKeyEvent gameKeyEvent = null;
            for (int32 index = 0; index < size; index++)
            {
                gameKeyEvent = ((GameKeyEvent)(Object)(list.objectArray[index]));
                if (gameKeyEvent != null)
                {
                    key = gameKeyEvent.getKey();
                    if (this.processInput(key) == 1)
                    {
                        break;
                    }
                }
            }
            this.clear();
            if ((size > 0) || (motionInputsIndex >= 0))
            {
                return 1;
            }
            else
            {
                return -1;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, GameInputStrings.getInstance().PROCESS_INPUT, e);
            return -1;
        }
        }
    

        public virtual int32 processMotionInputs()
        {
        int32 lastIndex = this.motionGestureEventList.size() - 1;
        if (lastIndex >= 0)
        {
            MotionGestureEvent motionGestureEvent = ((MotionGestureEvent)(Object)(this.motionGestureEventList.objectArray[lastIndex]));
            this.processMotionInput(motionGestureEvent);
        }
        this.motionGestureEventList.clear();
        return lastIndex;
        }
    

        public virtual void processMotionInput(MotionGestureEvent motionGestureEvent)
        {
        if (motionGestureEvent == null)
        {
            this.logUtil.putF("Exception: Bug", this, this.gameInputStrings.PROCESS_MOTION_INPUT);
            return;
        }
        TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
        if (JR.same(motionGestureInput, touchMotionGestureFactory.RELEASED))
        {
            GPoint point = motionGestureEvent.getCurrentPoint();
            GPoint rectPoint = this.rectangle.getPoint();
            if (this.rectangleCollisionUtil.isInside(rectPoint.getX(), rectPoint.getY(), this.rectangle.getMaxX() + 20, this.rectangle.getMaxY(), point.getX(), point.getY()))
            {
                if (this.clickTimeHelper.isTimeTNT())
                {
                    AllBinaryGameCanvas gameCanvas = ((AllBinaryGameCanvas)(Object)(this.getCanvas()));
                    gameCanvas.toggleMenu();
                }
            }
        }
        }
    }
}

