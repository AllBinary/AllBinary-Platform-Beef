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

    public class CommandFormInputProcessor : BasicMenuInputProcessor
    {
        public int32 MOTION_GESTURE_SOURCE_ID;
        public int32 CLICK_DELAY;
        public TimeDelayHelper clickTimeHelper;
        public int32 DOUBLE_CLICK_DELAY;
        public TimeDelayHelper doubleClickTimeHelper;
        public bool isSingleKeyProcessing;
        public ScrollSelectionForm form;
        public bool hasPressed;
        public String PROCESS_COMMAND;
        public String NAME_LABEL;

        public void jfields_CommandFormInputProcessor()
        {
            this.MOTION_GESTURE_SOURCE_ID = GameKeyEventFactory.getInstance().MOTION_GESTURE_SOURCE_ID;
            this.CLICK_DELAY = 150;
            this.clickTimeHelper = new TimeDelayHelper(this.CLICK_DELAY);
            this.DOUBLE_CLICK_DELAY = 1200;
            this.doubleClickTimeHelper = new TimeDelayHelper(this.DOUBLE_CLICK_DELAY);
            this.isSingleKeyProcessing = InputFeatureFactory.getInstance().isSingleKeyProcessing();
            this.hasPressed = false;
            this.PROCESS_COMMAND = "processCommand";
            this.NAME_LABEL = " ScrollSelectionForm: ";
        }
    

        public this(BasicArrayList gameKeyEventList, int32 playerInputId, MyCanvas gameCanvas, ScrollSelectionForm form) : base(gameKeyEventList, playerInputId, gameCanvas)
        {
            this.jfields_CommandFormInputProcessor();
        
        this.form = form;
        }
    

        public virtual int32 processInput(int32 key)
        {
        if ((((key == Canvas.LEFT) || (key == Canvas.RIGHT)) || (key == Canvas.UP)) || (key == Canvas.DOWN))
        {
            PrimaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
            this.form.processInputKey(key);
            return 1;
        }
        else if (key == Canvas.FIRE)
        {
            PrimaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
            return this.processCommand();
        }
        return 0;
        }
    

        public int32 processCommand()
        {
        CommandCurrentSelectionForm commandCurrentSelectionForm = ((CommandCurrentSelectionForm)(Object)(this.form));
        Command command = commandCurrentSelectionForm.getSelectedCommand();
        this.logUtil.putF(JR.toString(command), this, this.PROCESS_COMMAND);
        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if ((SWTUtil.isSWT && features.isFeature(openGLFeatureFactory.OPENGL)) && (!JR.same(command, GameCommandsFactory.getInstance().EXIT_COMMAND)))
        {
            new CommandRunnable(this, command).run();
        }
        else
        {
            PrimaryThreadPool.getInstance().runTask(new CommandRunnable(this, command));
        }
        if (JR.same(command, GameCommandsFactory.getInstance().QUIT_COMMAND))
        {
            return -1;
        }
        else
        {
            return 1;
        }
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
                key = gameKeyEvent.getKey();
                if (gameKeyEvent.getSourceId() != this.MOTION_GESTURE_SOURCE_ID)
                {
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
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e);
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
        TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
        MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
        if (JR.same(motionGestureInput, touchMotionGestureFactory.RELEASED))
        {
            GPoint point = motionGestureEvent.getCurrentPoint();
            if (this.form.isInForm(point))
            {
                int32 index = this.form.getSelectedIndexForPoint(point);
                if (index != (-1))
                {
                    PrimaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
                    if (index == this.form.getSelectedIndex())
                    {
                        if (this.clickTimeHelper.isTimeTNT())
                        {
                            this.processCommand();
                        }
                    }
                    else
                    {
                        this.form.setSelectedIndex(index);
                    }
                }
                else
                {
                }
            }
            if (this.hasPressed)
            {
                if (!(this.doubleClickTimeHelper.isTimeTNT()))
                {
                    this.logUtil.putF("Double Press", this, this.gameInputStrings.PROCESS_MOTION_INPUT);
                    this.processCommand();
                }
                this.doubleClickTimeHelper.delay = this.DOUBLE_CLICK_DELAY;
                this.doubleClickTimeHelper.setStartTimeTNT();
            }
            this.hasPressed = false;
        }
        else if (JR.same(motionGestureInput, touchMotionGestureFactory.PRESSED))
        {
            this.doubleClickTimeHelper.delay = 0;
            this.hasPressed = true;
        }
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_(base.toString()).append_(this.NAME_LABEL).append_(JR.toString(this.form)));
        }
    }
}

