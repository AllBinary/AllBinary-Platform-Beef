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

    public class PreGameSelectionGameInputProcessor : Processor, GameInputProcessorInterface, PlayerGameInputCompositeInterface
    {
        public LogUtil logUtil;
        public AllBinaryGameCanvas gameCanvas;
        public PreGameSelectorPaintable preGameSelectorPaintable;
        public TimeDelayHelper inputTimeHelper;
        public GameState nextGameState;
        public PlayerGameInput playerGameInput;
        public int32 lockedIndex;
        public ABRunnable abRunnable;

        public void jfields_PreGameSelectionGameInputProcessor()
        {
            this.logUtil = LogUtil.getInstance();
            this.inputTimeHelper = new TimeDelayHelper(650);
            this.abRunnable = new PreGameSelectionRunnable(this);
        }
    

        public this(AllBinaryGameCanvas gameCanvas, PreGameSelectorPaintable preGameSelectorPaintable, GameState nextGameState, int32 lockedIndex)
        {
            this.jfields_PreGameSelectionGameInputProcessor();
        this.gameCanvas = gameCanvas;
        this.preGameSelectorPaintable = preGameSelectorPaintable;
        this.nextGameState = nextGameState;
        this.playerGameInput = new GameInputProcessorComposite("Pre Game Selection", this);
        this.lockedIndex = lockedIndex;
        }
    

        public override void process()
        {
        this.getPlayerGameInput().update();
        }
    

        public virtual void onInput(BasicArrayList list)
        {
        int32 size = list.size();
        for (int32 index = 0; index < size; index++)
        {
            Object anyType = list.get(index);
            int32 key = GameKeyEventUtil.getKey(anyType);
            if ((((key == Canvas.LEFT) || (key == Canvas.RIGHT)) || (key == Canvas.UP)) || (key == Canvas.DOWN))
            {
                if (this.inputTimeHelper.isTimeTNT())
                {
                    SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
                    this.getPreGameSelectorPaintable().getPreGameSelectionForm().processInputKey(key);
                    break;
                }
            }
            else if (key == Canvas.KEY_NUM0)
            {
                int32 selectedIndex = this.preGameSelectorPaintable.getPreGameSelectionForm().getSelectedIndex();
                if ((selectedIndex < this.lockedIndex) || (!(LockedUtil.getInstance().isLocked())))
                {
                    if (!(this.abRunnable.isRunning()))
                    {
                        this.abRunnable.setRunning(true);
                        ThreadObjectUtil.getInstance().processThread(this.abRunnable);
                    }
                    break;
                }
                else
                {
                    LockedFeatureNotificationUtil.getInstance().fire();
                }
            }
        }
        list.clear();
        }
    

        public virtual PreGameSelectorPaintable getPreGameSelectorPaintable()
        {
        return this.preGameSelectorPaintable;
        }
    

        public virtual void processInput(AllBinaryLayerManager layerManager)
        {
        }
    

        public virtual void initInputProcessors()
        {
        }
    

        public virtual String getName()
        {
        return JR.toString(this);
        }
    

        public virtual PlayerGameInput getPlayerGameInput()
        {
        return this.playerGameInput;
        }
    }

    public class PreGameSelectionRunnable : ABRunnable
    {
        public PreGameSelectionGameInputProcessor inputProcessor;
        

        public this(PreGameSelectionGameInputProcessor inputProcessor)
        {
            this.inputProcessor = inputProcessor;
        }
        

        public virtual void run()
        {
            {
                this.setRunning(true);
                SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
                this.inputProcessor.gameCanvas.setGameState(this.inputProcessor.nextGameState);
                GameKeyEventHandler.getInstance().removeListener(this.inputProcessor.getPlayerGameInput());
                this.setRunning(false);
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.setRunning(false);
                LogUtil logUtil = LogUtil.getInstance();
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            }
        }
    }
}

