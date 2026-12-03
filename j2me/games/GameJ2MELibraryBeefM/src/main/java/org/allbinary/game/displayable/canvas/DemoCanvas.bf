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

    public class DemoCanvas : RunnableCanvas, GameCanvasRunnableInterface, MenuListener, DisplayChangeEventListener, DemoPaintableInterface
    {
        public BasicColorFactory basicColorFactory;
        public MyCommandsFactory myCommandsFactory;
        public GameAdStateFactory gameAdStateFactory;
        public GameInputStrings gameInputStrings;
        public GameStateFactory gameStateFactory;
        public ThreadFactoryUtil threadFactoryUtil;
        public FormUtil formUtil;
        public Paintable fullscreenPaintable;
        public StatePaintable basicGameDemoPaintable;
        public SpecialAnimation specialAnimationInterface;
        public Animation paintedSpecialAnimationInterface;
        public FullScreenUtil fullScreenUtil;
        public AllBinaryGameCanvas gameCanvas;
        public HighScoresHelperBase highScoresHelper;
        public HighScoresPaintable realHighScoresPaintable;
        public Paintable highScoresPaintable;
        public int32 state;
        public Thread canvasThread;
        public TimeDelayHelper timeDelayHelper;
        public BasicColor basicColor;
        public AbeClientInformationInterface abeClientInformation;
        public HighScoresFactoryInterface highScoresFactoryInterface;
        public BasicMenuInputProcessor menuInputProcessor;
        public ScrollSelectionForm menuForm;
        public BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface;
        public bool initialized;
        public DemoGameStartupRunnable demoGameRunnable;
        public Paintable defaultPaintableInterface;
        public PaintableInterface paintableInterface;
        public InitUpdatePaintable overlayPaintable;
        public PaintableInterface progressPaintable;
        public int32 tempWait;
        public InputToGameKeyMapping inputToGameKeyMapping;
        public GameRunnable gameRunnable;
        public bool isSingleKeyRepeatableProcessing;
        public GameKey NONE;
        public GameKeyEventFactory gameKeyEventFactory;
        public int32 lastKeyNotMapped;
        public String SET_STATE;
        public BaseGameStatistics baseGameStatistics;
        public const int32 id = 0;
        public const String BOT_GAME_STATS = "Bot Game Statistics: ";
        public const int32 TYPE = 3;

        public void jfields_DemoCanvas()
        {
            this.basicColorFactory = BasicColorFactory.getInstance();
            this.myCommandsFactory = MyCommandsFactory.getInstance();
            this.gameAdStateFactory = GameAdStateFactory.getInstance();
            this.gameInputStrings = GameInputStrings.getInstance();
            this.gameStateFactory = GameStateFactory.getInstance();
            this.threadFactoryUtil = ThreadFactoryUtil.getInstance();
            this.formUtil = FormUtil.getInstance();
            this.fullscreenPaintable = FullScreenPaintableFactory.getInstance().paintable;
            this.basicGameDemoPaintable = StatePaintableFactory.getInstance();
            this.specialAnimationInterface = SpecialAnimation.getInstance();
            this.paintedSpecialAnimationInterface = SpecialAnimation.getInstance();
            this.fullScreenUtil = FullScreenUtil.getInstance();
            this.gameCanvas = NullGameCanvas.getInstance();
            this.highScoresHelper = new HighScoresHelper();
            this.realHighScoresPaintable = new HighScoresPaintable();
            this.highScoresPaintable = NullPaintable.getInstance();
            this.state = 0;
            this.canvasThread = NullThread.NULL_THREAD;
            this.timeDelayHelper = new TimeDelayHelper(6000);
            this.basicColor = this.basicColorFactory.RED;
            this.menuInputProcessor = NoMenuInputProcessor.getInstance();
            this.menuForm = ScrollSelectionForm.getNullScrollSelectionForm();
            this.defaultPaintableInterface = NullPaintable.getInstance();
            this.paintableInterface = NullPaintable.getInstance();
            this.progressPaintable = ProgressCanvasFactory.getLazyInstance();
            this.tempWait = NullWaitGameRunnable.getInstance().WAIT;
            this.inputToGameKeyMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping();
            this.gameRunnable = NullWaitGameRunnable.getInstance();
            this.isSingleKeyRepeatableProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS);
            this.NONE = GameKeyFactory.getInstance().NONE;
            this.gameKeyEventFactory = GameKeyEventFactory.getInstance();
            this.lastKeyNotMapped = -1;
            this.SET_STATE = "setState";
            this.baseGameStatistics = GameStatisticsFactory.getInstance();
        }
    

        public this(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, HighScoresFactoryInterface highScoresFactoryInterface, Paintable paintable, InitUpdatePaintable overlayPaintable, BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface, bool isContinue) : base(commandListener, CurrentDisplayableFactory.getInstance().DEFAULT_CHILD_NAME_LIST, true)
        {
            this.jfields_DemoCanvas();
        
        this.abeClientInformation = abeClientInformation;
        this.setWait(NullWaitGameRunnable.getInstance().WAIT);
        this.gameInitializationInterfaceFactoryInterface = gameInitializationInterfaceFactoryInterface;
        GameInitializationUtil.getInstance().initDemo(abeClientInformation, this, gameInitializationInterfaceFactoryInterface);
        ResizableListenerHandler.getInstance().fireEvent(false);
        this.overlayPaintable = overlayPaintable;
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.setDefaultPaintableInterface(paintable);
        this.setPaintableInterface(this.getDefaultPaintableInterface());
        if (isContinue)
        {
            this.addCommand(GameCommandsFactory.getInstance().CONTINUE_COMMAND);
        }
        if (ChangedGameFeatureListener.getInstance().isChangedFeature(GameFeatureFactory.getInstance().SOUND))
        {
            this.mediaInit();
        }
        this.demoGameRunnable = new DemoGameStartupRunnable(this);
        DisplayChangeEventHandler.getInstance().addListenerInterface(this);
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
        {
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_(this.commonLabels.START_LABEL).append_(JR.toString(this.displayInfo))), this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT);
            ScrollSelectionForm scrollSelectionForm = this.getMenuForm();
            if (scrollSelectionForm != null)
            {
                FormType formType = FormTypeFactory.getInstance().getFormType();
                Rectangle rectangle = this.formUtil.createFormRectangle();
                scrollSelectionForm.init(rectangle, formType);
            }
            this.overlayPaintable.init();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
        }
        }
    

        public virtual Object[] getCustomCommands()
        {
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        if (J2MEUtil.isHTML())
        {
            Object[] commandArray = new Object[] (gameCommandsFactory.START_COMMAND, HighScoreCommands.getInstance().DISPLAY, GameInputMappingCanvas.DISPLAY, gameCommandsFactory.DISPLAY_ABOUT);
            return commandArray;
        }
        else
        {
            BasicArrayList commandList = new BasicArrayListD();
            commandList.add(gameCommandsFactory.START_COMMAND);
            InApplicationPurchaseFactory inApplicationPurchaseFactory = InApplicationPurchaseFactory.getInstance();
            if (inApplicationPurchaseFactory.isEnabled())
            {
                BasicArrayList list = LockableFeatureFactory.getInstance().getList();
                if ((list.size() > 0) && (!(inApplicationPurchaseFactory.isPurchased(((LockableFeature)(Object)(list.get(0)))))))
                {
                    commandList.add(gameCommandsFactory.BUY_COMMAND);
                }
            }
            commandList.add(HighScoreCommands.getInstance().DISPLAY);
            {
                bool isOverScan = OperatingSystemFactory.getInstance().getOperatingSystemInstance().isOverScan();
                if (SWTUtil.isSWT)
                {
                    commandList.add(GameInputMappingCanvas.DISPLAY);
                }
                else if (!(isOverScan))
                {
                    commandList.add(gameCommandsFactory.DISPLAY_OPTIONS);
                    commandList.add(gameCommandsFactory.DISPLAY_LOAD_FORM);
                    commandList.add(GameInputMappingCanvas.DISPLAY);
                }
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
            }
            commandList.add(gameCommandsFactory.DISPLAY_ABOUT);
            Object[] commandArray = commandList.toArray();
            return commandArray;
        }
        }
    

        public override void initCommands(CommandListener cmdListener)
        {
        this.removeAllCommands();
        Object[] commandArray = this.getCustomCommands();
        int32 size = ((int32)commandArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            this.addCommand(((Command)(Object)(commandArray[index])));
        }
        CustomGameMenuUtil.add(this);
        this.setCommandListener(cmdListener);
        }
    

        public virtual void initPostPaint()
        {
        }
    

        public virtual void mediaInit()
        {
        AllBinaryMediaManager.init(EarlySoundsFactory.getInstance());
        }
    

        public virtual void itemStateChanged(LcduiItem item)
        {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
        }
    

        public virtual void initMenu()
        {
        this.close();
        CommandTextItemArrayFactory commandTextItemArrayFactory = DemoLimitedCommandTextItemArrayFactory.getInstance().getCommandTextItemArrayFactory();
        ABCustomItem[] items = commandTextItemArrayFactory.getInstance(this.getCommandStack(), this.basicColorFactory.BLACK, this.basicColorFactory.WHITE);
        FormType formType = FormTypeFactory.getInstance().getFormType();
        Rectangle rectangle = this.formUtil.createFormRectangle();
        PreLogUtil.put(JR.toString(new StringMaker().append_(this.commonLabels.START_LABEL).append_(JR.toString(this.displayInfo))), this, "initMenu");
        ScrollSelectionForm scrollSelectionForm = CommandCurrentSelectionFormFactory.getInstance(StringUtil.getInstance().EMPTY_STRING, items, rectangle, formType, 15, true, this.basicColorFactory.BLACK, this.basicColorFactory.WHITE);
        this.setMenuForm(scrollSelectionForm);
        FormType formType2 = FormTypeFactory.getInstance().getFormType();
        Rectangle rectangle2 = this.formUtil.createFormRectangle();
        scrollSelectionForm.init(rectangle2, formType2);
        if (!JR.same(this.getMenuForm(), ScrollSelectionFormNoneFactory.getInstance()))
        {
            this.setMenuInputProcessor(new CommandFormInputProcessor(new BasicArrayListD(), -1, this, this.getMenuForm()));
        }
        this.open();
        }
    

        public virtual void open()
        {
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.getMenuInputProcessor());
        GameKeyEventHandler.getInstance().addListener(this.getMenuInputProcessor());
        }
    

        public virtual void close()
        {
        BasicMotionGesturesHandler.getInstance().removeListener(this.getMenuInputProcessor());
        GameKeyEventHandler.getInstance().removeListener(this.getMenuInputProcessor());
        }
    

        public virtual int32 getSourceId()
        {
        return DemoCanvas.id;
        }
    

        public override void keyPressed(int32 keyCode)
        {
        this.keyPressedByDevice(keyCode, 0);
        }
    

        public override void keyReleased(int32 keyCode)
        {
        this.keyReleasedByDevice(keyCode, 0);
        }
    

        public override void keyRepeated(int32 keyCode)
        {
        this.keyRepeatedByDevice(keyCode, 0);
        }
    

        public override void keyPressedByDevice(int32 keyCode, int32 deviceId)
        {
        this.addGameKeyEvent(keyCode, false);
        }
    

        public override void keyReleasedByDevice(int32 keyCode, int32 deviceId)
        {
        this.removeGameKeyEvent(keyCode, false);
        }
    

        public override void keyRepeatedByDevice(int32 keyCode, int32 deviceId)
        {
        if (this.isSingleKeyRepeatableProcessing)
        {
            this.addGameKeyEvent(keyCode, true);
        }
        }
    

        public void addGameKeyEvent(int32 keyCode, bool repeated)
        {
        {
            GameKey gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            if (!JR.same(gameKey, this.NONE))
            {
                GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
                DownGameKeyEventHandler.getInstance().fireEvent(gameKeyEvent);
            }
            else
            {
                if (this.lastKeyNotMapped != keyCode)
                {
                    this.lastKeyNotMapped = keyCode;
                    this.logUtil.putF(JR.toString(new StringMaker().append_(this.gameInputStrings.NO_KEY).appendint(keyCode)), this, this.gameInputStrings.ADD_KEY_EVENT);
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e);
        }
        }
    

        public void removeGameKeyEvent(int32 keyCode, bool repeated)
        {
        {
            GameKey gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            if (!JR.same(gameKey, this.NONE))
            {
                GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
                UpGameKeyEventHandler.getInstance().fireEvent(gameKeyEvent);
            }
            else
            {
                this.logUtil.putF(JR.toString(new StringMaker().append_(this.gameInputStrings.NO_KEY).appendint(keyCode)), this, this.gameInputStrings.REMOVE_KEY_EVENT);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Key Event Error", this, this.gameInputStrings.REMOVE_KEY_EVENT, e);
        }
        }
    

        public override void pause()
        {
        this.close();
        this.setPaused(true);
        this.gameRunnable = NullWaitGameRunnable.getInstance();
        this.gameCanvas.pause();
        }
    

        public override void unPause()
        {
        this.open();
        this.gameCanvas.unPause();
        this.gameRunnable = this.gameCanvas.gameRunnable;
        this.setPaused(false);
        }
    

        public override bool isPausable()
        {
        if (JR.same(CurrentDisplayableFactory.getInstance().getUsedRunnable(), NullWaitGameRunnable.getInstance()))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual bool isGameOver()
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(this.commonStrings.NOT_IMPLEMENTED).append_(" since not a game")), this, "isGameOver");
        return false;
        }
    

        public virtual void setLoadStateHashtable(ABHashtable hashtable)
        {
        this.logUtil.putF("Trying to continue a demo lol - only continue a game canvas not the demo", this, "setLoadStateHashtable");
        }
    

        public virtual ABHashtable getLoadStateHashtable()
        {
        this.logUtil.putF("Trying to continue a demo lol - only continue a game canvas not the demo", this, "getLoadStateHashtable");
        return this.stdUtil.NULL_TABLE;
        }
    

        public virtual ABHashtable getCurrentStateHashtable()
        {
        this.logUtil.putF("Trying to save the AI lol", this, "getCurrentStateHashtable");
        return this.stdUtil.NULL_TABLE;
        }
    

        public virtual void setHighScoreSubmitted(bool isNotUsed)
        {
        }
    

        public override void paint(Graphics graphics)
        {
        this.paintableInterface.paint(graphics);
        this.paintedSpecialAnimationInterface.paintXY(graphics, 0, 0);
        this.highScoresPaintable.paint(graphics);
        this.getBasicGameDemoPaintable().paint(graphics);
        this.overlayPaintable.paint(graphics);
        this.fullscreenPaintable.paint(graphics);
        this.progressPaintable.paint(graphics);
        }
    

        public virtual void paintThreed(Graphics graphics)
        {
        this.paintableInterface.paintThreed(graphics);
        this.paintedSpecialAnimationInterface.paintThreedXYZ(graphics, 0, 0, 0);
        }
    

        public virtual void processGameOver()
        {
        this.logUtil.putF("Not Implemented since not a game", this, "setGameOver");
        }
    

        public virtual void demoStateChange()
        {
        int32 newState = this.state + 1;
        if (newState > 2)
        {
            newState = 0;
        }
        else if (newState == 2)
        {
            if (!(this.highScoresHelper.isAnyHighScores()))
            {
                newState = 0;
            }
            else
            {
                HighScores highScores = this.highScoresHelper.getNextHighScores();
                if (JR.same(highScores, NullHighScoresSingletonFactory.getInstance()))
                {
                    newState = 0;
                }
                else
                {
                    this.getRealHighScoresPaintable().setHighScores(highScores);
                }
            }
        }
        this.setState(newState);
        this.updateDemoState();
        }
    

        public virtual void updateDemoState()
        {
        PreLogUtil.put(JR.toString(SmallIntegerSingletonFactory.getInstance().createInstance(this.state)), this, this.SET_STATE);
        this.getBasicGameDemoPaintable().setState(this.state);
        if (this.state == 0)
        {
            this.highScoresPaintable = NullPaintable.getInstance();
            this.paintedSpecialAnimationInterface = this.getSpecialAnimationInterface();
            if ((!(this.demoGameRunnable.isRunning())) && this.gameCanvas.isInitialized())
            {
                this.getSpecialAnimationInterface().reset();
            }
        }
        else if (this.state == 1)
        {
            this.paintedSpecialAnimationInterface = SpecialAnimation.getInstance();
        }
        else if (this.state == 2)
        {
            this.highScoresPaintable = this.getRealHighScoresPaintable();
        }
        GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
        gameAdState.processPageAdState();
        }
    

        public virtual int32 getNextRandom()
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    

        public virtual AllBinaryGameLayerManager createGameLayerManager(int32 randomValue)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    

        public virtual GameCanvasRunnableInterface createRunnable(int32 randomLevel)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    

        public virtual void create()
        {
        PreLogUtil.put(this.commonStrings.START, this, "create");
        this.highScoresPaintable = NullPaintable.getInstance();
        int32 randomLevel = this.getNextRandom();
        this.gameCanvas = ((AllBinaryGameCanvas)(Object)(this.createRunnable(randomLevel)));
        this.basicColor = this.gameCanvas.getLayerManager().getForegroundBasicColor();
        this.getRealHighScoresPaintable().setBasicColorP(this.basicColor);
        this.gameCanvas.setGameCanvasStartListener(this);
        GameInfo gameInfo = this.gameCanvas.getLayerManager().getGameInfo();
        this.getHighScoresFactoryInterface().fetchHighScores(gameInfo, this.highScoresHelper);
        }
    

        public virtual void start()
        {
        AllBinaryGameCanvas gameCanvas = this.gameCanvas;
        PreLogUtil.put(JR.toString(new StringMaker().append_("Game Thread in DemoCanvas: ").append_(this.stringUtil.toString(gameCanvas))), this, this.commonStrings.START);
        this.canvasThread = this.threadFactoryUtil.getInstanceGameCanvasRunnable(gameCanvas);
        this.gameCanvas.setThread(this.canvasThread);
        this.threadFactoryUtil.start(this.canvasThread);
        if (this.getWait() == NullWaitGameRunnable.getInstance().WAIT)
        {
            this.setWait(this.getTempWait());
        }
        }
    

        public virtual void preDemoProcess()
        {
        if ((!(this.gameCanvas.isInitialized())) || (JR.sameString(this.gameCanvas.getTitle(), NullGameCanvas.NO_GAME)))
        {
            if (AllBinaryMediaManager.update())
            {
                if (!(PrimaryPlayerQueueFactory.getInstance().process()))
                {
                    SecondaryPlayerQueueFactory.getInstance().process();
                }
            }
        }
        this.overlayPaintable.update();
        }
    

        public override void process()
        {
        base.process();
        this.getMenuInputProcessor().processInputList();
        this.preDemoProcess();
        if (this.state == 0)
        {
            IndexedAnimationBehavior indexedAnimationBehavior = (((IndexedAnimationBehavior)(Object)(this.getSpecialAnimationInterface().getAnimationBehavior())));
            if (indexedAnimationBehavior.loopIndex < 1)
            {
                this.timeDelayHelper.setStartTimeTNT();
            }
            DemoGameMidlet demoGameMidlet = ((DemoGameMidlet)(Object)(this.getCustomCommandListener()));
            if ((!JR.same(this.gameCanvas, NullGameCanvas.getInstance())) && this.gameCanvas.isGameOver())
            {
                this.stopGameDemo();
                int32 randomLevel = this.getNextRandom();
                GameInfo gameInfo = this.gameCanvas.getLayerManager().getGameInfo();
                gameInfo.setCurrentLevel(randomLevel);
                this.gameCanvas.setGameOver(false);
                this.start();
            }
            else if ((JR.same(this.gameCanvas, NullGameCanvas.getInstance())) && demoGameMidlet.isReady())
            {
                if (!(this.demoGameRunnable.isRunning()))
                {
                    this.startDemoGame();
                    this.demoGameRunnable.setRunning(true);
                    Thread thread = this.threadFactoryUtil.getInstanceForRunnable(this.demoGameRunnable);
                    this.demoGameRunnable.setThread(thread);
                    this.threadFactoryUtil.start(thread);
                }
            }
        }
        }
    

        public void startDemoGame()
        {
        DemoCanvasProgressUtil.showProgress(this);
        }
    

        public virtual void stopGameDemo()
        {
        if (!JR.same(this.gameCanvas, NullGameCanvas.getInstance()))
        {
            this.logUtil.putF("Set Running False", this, "stopGameDemo");
            this.gameCanvas.setRunning(false);
        }
        ThreadUtil.getInstance().join(this.canvasThread);
        }
    

        public virtual void showGamePaintable()
        {
        String METHOD_NAME = "showGamePaintable";
        PreLogUtil.put(this.commonStrings.START, this, METHOD_NAME);
        bool isDefault = J2MEUtil.isHTML();
        if (((!JR.same(this.gameCanvas, NullGameCanvas.getInstance())) && ((this.gameCanvas.isRunning() || isDefault) || SWTUtil.isSWT)) && (!((this.gameCanvas.getType() == NullGameCanvas.TYPE))))
        {
            this.gameRunnable = this.gameCanvas.gameRunnable;
            PreLogUtil.put("Showing Game", this, METHOD_NAME);
            this.setPaintableInterface(this.gameCanvas);
        }
        else
        {
            this.gameRunnable = NullWaitGameRunnable.getInstance();
            PreLogUtil.put("Not Showing Game", this, METHOD_NAME);
            this.setPaintableInterface(this.getDefaultPaintableInterface());
        }
        }
    

        public virtual bool isReadyForStateChange()
        {
        return (!(this.demoGameRunnable.isRunning())) && this.gameCanvas.isInitialized();
        }
    

        public virtual void processGame()
        {
        this.gameRunnable.run();
        if ((!(this.specialAnimationInterface.isComplete())) && this.isReadyForStateChange())
        {
            this.specialAnimationInterface.nextFrame();
        }
        if (this.timeDelayHelper.isTimeTNT() && this.isReadyForStateChange())
        {
            this.demoStateChange();
        }
        else
        {
            this.process();
        }
        }
    

        public override void run()
        {
        this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
        {
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            Features features = Features.getInstance();
            OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
            progressCanvas.addNormalPortion(50, "Demo Thread");
            this.setCurrentThread();
            this.setRunning(true);
            if (features.isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND))
            {
                progressCanvas.end();
            }
            else
            {
                progressCanvas.addNormalPortion(50, "Demo Thread Running");
            }
            this.fullScreenUtil.initOnRun(this, this.getCustomCommandListener());
            this.initMenu();
            this.initPostPaint();
            this.updateDemoState();
            if (features.isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD))
            {
                while ((JR.same(this.gameCanvas, NullGameCanvas.getInstance())) || (!(this.gameCanvas.isInitialized())))
                {
                    this.loopTimeHelper.setStartTimeTNT();
                    this.processGame();
                    this.processLoopSleep();
                }
                DemoGameRunnable demoGameRunnable = new DemoGameRunnable(this);
                CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                currentDisplayableFactory.setRunnable(demoGameRunnable);
                currentDisplayableFactory.setMyCanvas(this);
                OpenGLThreadUtil.getInstance().onResume();
            }
            if (features.isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD) || J2MEUtil.isHTML())
            {
                DemoGameRunnable demoGameRunnable = new DemoGameRunnable(this);
                CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                currentDisplayableFactory.setRunnable(demoGameRunnable);
                currentDisplayableFactory.setMyCanvas(this);
            }
            else
            {
                while (this.isRunning())
                {
                    this.run3();
                }
                this.end();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
        this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        }
    

        public virtual void run3()
        {
        this.loopTimeHelper.setStartTimeTNT();
        this.processGame();
        this.processLoopSleep();
        }
    

        public override void setRunning(bool running)
        {
        base.setRunning(running);
        {
            Features features = Features.getInstance();
            OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
            if (running)
            {
            }
            else
            {
                if ((features.isDefault(openGLFeatureFactory.OPENGL) || J2MEUtil.isHTML()) || SWTUtil.isSWT)
                {
                    CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                    currentDisplayableFactory.clearRunnable();
                    this.end();
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.SET_RUNNING, e);
        }
        }
    

        public virtual void end()
        {
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        Features features = Features.getInstance();
        this.baseGameStatistics.add(JR.toString(new StringMaker().append_(DemoCanvas.BOT_GAME_STATS).append_(JR.toString(this.baseGameStatistics)).append_(CommonSeps.getInstance().NEW_LINE)));
        this.baseGameStatistics.init();
        if (features.isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND))
        {
            progressCanvas.start();
        }
        this.logUtil.putF("Demo End", this, this.commonStrings.RUN);
        this.close();
        DisplayChangeEventHandler.getInstance().removeListener(this);
        this.stopGameDemo();
        }
    

        public virtual void setGameState(GameState gameState)
        {
        }
    

        public virtual GameState getGameState()
        {
        return this.gameStateFactory.PLAYING_GAME_STATE;
        }
    

        public virtual AllBinaryGameCanvas getGameCanvasRunnableInterface()
        {
        return this.gameCanvas;
        }
    

        public virtual bool isDemoLoading()
        {
        AllBinaryGameCanvas gameCanvas = this.gameCanvas;
        if (JR.same(gameCanvas, NullGameCanvas.getInstance()))
        {
            return true;
        }
        else if (gameCanvas.isInitialized())
        {
            return false;
        }
        return true;
        }
    

        public virtual int32 getState()
        {
        return this.state;
        }
    

        public virtual void setState(int32 state)
        {
        this.state = state;
        }
    

        public virtual bool isHighScoreSubmitted()
        {
        this.logUtil.putF("Wow the AI got a high score!", this, "isHighScoreSubmitted");
        return false;
        }
    

        public virtual HighScoresPaintable getRealHighScoresPaintable()
        {
        return this.realHighScoresPaintable;
        }
    

        public virtual void setSpecialAnimationInterface(SpecialAnimation specialAnimationInterface)
        {
        specialAnimationInterface.setFrame(0);
        this.specialAnimationInterface = specialAnimationInterface;
        }
    

        public virtual SpecialAnimation getSpecialAnimationInterface()
        {
        return this.specialAnimationInterface;
        }
    

        public virtual void setPaintableInterface(PaintableInterface paintableInterface)
        {
        this.paintableInterface = paintableInterface;
        }
    

        public virtual PaintableInterface getPaintableInterface()
        {
        return this.paintableInterface;
        }
    

        public virtual void setDefaultPaintableInterface(Paintable defaultPaintableInterface)
        {
        this.defaultPaintableInterface = defaultPaintableInterface;
        }
    

        public virtual Paintable getDefaultPaintableInterface()
        {
        return this.defaultPaintableInterface;
        }
    

        public virtual HighScoresFactoryInterface getHighScoresFactoryInterface()
        {
        return this.highScoresFactoryInterface;
        }
    

        public virtual void setMenuInputProcessor(BasicMenuInputProcessor menuInputProcessor)
        {
        this.menuInputProcessor = menuInputProcessor;
        }
    

        public virtual BasicMenuInputProcessor getMenuInputProcessor()
        {
        return this.menuInputProcessor;
        }
    

        public virtual ScrollSelectionForm getMenuForm()
        {
        return this.menuForm;
        }
    

        public virtual void setMenuForm(ScrollSelectionForm menuForm)
        {
        this.menuForm = menuForm;
        }
    

        public virtual bool isInitialized()
        {
        return this.initialized;
        }
    

        public virtual Paintable getOverlayPaintable()
        {
        return this.overlayPaintable;
        }
    

        public virtual void setBasicGameDemoPaintable(StatePaintable basicGameDemoPaintable)
        {
        this.basicGameDemoPaintable = basicGameDemoPaintable;
        }
    

        public virtual StatePaintable getBasicGameDemoPaintable()
        {
        return this.basicGameDemoPaintable;
        }
    

        public virtual void setTempWait(int32 tempWait)
        {
        this.tempWait = tempWait;
        }
    

        public virtual int32 getTempWait()
        {
        return this.tempWait;
        }
    

        public override bool isSingleThread()
        {
        return OpenGLFeatureUtil.getInstance().isAnyThreed() || SWTUtil.isSWT;
        }
    

        public virtual bool isRunningInAnotherThread()
        {
        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD))
        {
            return true;
        }
        else
        {
            return this.isRunning();
        }
        }
    

        public virtual BasicBuildGameInitializerFactory getGameInitializationInterfaceFactoryInterface()
        {
        return this.gameInitializationInterfaceFactoryInterface;
        }
    

        public override int32 getType()
        {
        return DemoCanvas.TYPE;
        }
    

        public override String getTitle()
        {
        return base.getTitle();
        }
    

        public override bool isPaused()
        {
        return base.isPaused();
        }
    }
}

