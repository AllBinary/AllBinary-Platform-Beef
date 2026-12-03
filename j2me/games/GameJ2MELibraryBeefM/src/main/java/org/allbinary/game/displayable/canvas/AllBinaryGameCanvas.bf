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

    public class AllBinaryGameCanvas : RunnableCanvas, AllBinaryGameCanvasInterface, GameCanvasRunnableInterface, MenuListener, IntermissionCompositeInterface, IntermissionEnableListenerInterface, PopupMenuInterface, DisplayChangeEventListener, UpdateMyFontInterface
    {
        public BasicColorFactory basicColorFactory;
        public BasicColorSetUtil basicSetColorUtil;
        public TouchFeatureFactory touchFeatureFactory;
        public OpenGLFeatureFactory openGLFeatureFactory;
        public TouchButtonFactory touchButtonFactory;
        public GameAdStateFactory gameAdStateFactory;
        public GameStrings gameStrings;
        public GameInputStrings gameInputStrings;
        public GameStateFactory gameStateFactory;
        public GameTickTimeDelayHelper gameTickTimeDelayHelper;
        public GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton;
        public GameCanvasRunnable gameRunnable;
        public GameCanvasPauseRunnable gamePauseRunnable;
        public FormUtil formUtil;
        public MyFormUtil myFormUtil;
        public MyFontProcessor updateMyFontProcessor;
        public MyFontProcessor myFontProcessor;
        public Paintable gameSpecificPaintable;
        public SensorGameUpdateProcessor sensorGameUpdateProcessor;
        public EndGameInfo endGameInfo;
        public IntermissionInterface startIntermissionInterface;
        public IntermissionInterface endLevelIntermissionInterface;
        public AllBinaryGameLayerManager gameLayerManager;
        public GameState gameState;
        public bool gameOver;
        public bool initialized;
        public TimeDelayHelper gameStateTimeHelper;
        public HighScoresHelperBaseInterface highScoresHelper;
        public bool highScoreSubmitted;
        public HighScoresPaintable realHighScoresPaintable;
        public Paintable highScoresPaintable;
        public BasicArrayList localPlayerGameInputList;
        public bool isCheating;
        public ABHashtable hashtable;
        public bool isSingleKeyRepeatableProcessing;
        public BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface;
        public Paintable touchButtonsPaintable;
        public Paintable touchPaintable;
        public PlayerGameInput cheatProcessor;
        public Processor gameInputProcessor;
        public Processor endGameProcessor;
        public Processor realEndGameProcessor;
        public Processor startIntermissionProcessor;
        public Processor realStartIntermissionProcessor;
        public Paintable endGamePaintable;
        public Paintable endGameStatePaintable;
        public Paintable nonBotPaintable;
        public Paintable intermissionPaintable;
        public InitUpdatePaintable startIntermissionPaintable;
        public Processor mainStateProcessor;
        public Processor processGameProcessor;
        public HighScoresFactoryInterface highScoresFactoryInterface;
        public int32 startLevel;
        public BasicMenuInputProcessor mainMenuInputProcessor;
        public BasicMenuInputProcessor popupMenuInputProcessor;
        public BasicMenuInputProcessor menuInputProcessor;
        public ScrollSelectionForm menuForm;
        public Paintable formPaintable;
        public Paintable openMenuPaintable;
        public Paintable menuPaintable;
        public BaseTouchInput currentTouchInputFactory;
        public ColorFillBasePaintable colorFillPaintable;
        public BaseGameStatistics baseGameStatistics;
        public PlayerQueue primaryPlayerQueue;
        public PlayerQueue secondaryPlayerQueue;
        public String BUILD_GAME;
        public GameTypeFactory gameTypeFactory;
        public ScreenCapture screenCapture;
        public BasicMotionGesturesHandler basicMotionGesturesHandler;
        public GameKeyEventHandler gameKeyEventHandler;
        public DemoGameBehavior gameBehavior;
        public BaseMenuBehavior menuBehavior;
        public PaintableInterface progressPaintable;
        public int32 fontHeightP;
        public DemoPaintableInterface gameCanvasStartListener;
        public InputProcessor rawGameInputProcessor;
        public InputProcessor rawInputProcessor;
        public InputProcessor inputProcessor;
        public int64 YIELD_SLEEP;
        public const int32 id = 0;
        public const int32 TYPE = 2;

        public void jfields_AllBinaryGameCanvas()
        {
            this.basicColorFactory = BasicColorFactory.getInstance();
            this.basicSetColorUtil = BasicColorSetUtil.getInstance();
            this.touchFeatureFactory = TouchFeatureFactory.getInstance();
            this.openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
            this.touchButtonFactory = TouchButtonFactory.getInstance();
            this.gameAdStateFactory = GameAdStateFactory.getInstance();
            this.gameStrings = GameStrings.getInstance();
            this.gameInputStrings = GameInputStrings.getInstance();
            this.gameStateFactory = GameStateFactory.getInstance();
            this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
            this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
            this.gameRunnable = new GameCanvasRunnable(this);
            this.gamePauseRunnable = new GameCanvasPauseRunnable(this);
            this.formUtil = FormUtil.getInstance();
            this.myFormUtil = MyFormUtil.getInstance();
            this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
            this.myFontProcessor = this.updateMyFontProcessor;
            this.gameSpecificPaintable = NullPaintable.getInstance();
            this.sensorGameUpdateProcessor = new SingleSensorGameUpdateProcessor();
            this.endGameInfo = new EndGameInfo();
            this.startIntermissionInterface = new Intermission();
            this.endLevelIntermissionInterface = new Intermission();
            this.gameLayerManager = AllBinaryGameLayerManager.getNullInstance();
            this.gameState = this.gameStateFactory.NO_GAME_STATE;
            this.gameStateTimeHelper = new TimeDelayHelper(0);
            this.realHighScoresPaintable = new HighScoresPaintable();
            this.highScoresPaintable = NullPaintable.getInstance();
            this.localPlayerGameInputList = new BasicArrayListD();
            this.hashtable = this.stdUtil.NULL_TABLE;
            this.gameInitializationInterfaceFactoryInterface = BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY;
            this.touchButtonsPaintable = NullPaintable.getInstance();
            this.touchPaintable = NullPaintable.getInstance();
            this.cheatProcessor = NoPlayerGameInput.getInstance();
            this.gameInputProcessor = Processor.getInstance();
            this.endGameProcessor = Processor.getInstance();
            this.realEndGameProcessor = Processor.getInstance();
            this.startIntermissionProcessor = Processor.getInstance();
            this.realStartIntermissionProcessor = Processor.getInstance();
            this.endGamePaintable = NullPaintable.getInstance();
            this.endGameStatePaintable = NullPaintable.getInstance();
            this.nonBotPaintable = NullPaintable.getInstance();
            this.intermissionPaintable = NullPaintable.getInstance();
            this.startIntermissionPaintable = NullInitUpdatePaintable.getInstance();
            this.mainStateProcessor = Processor.getInstance();
            this.processGameProcessor = Processor.getInstance();
            this.mainMenuInputProcessor = NoMenuInputProcessor.getInstance();
            this.popupMenuInputProcessor = NoMenuInputProcessor.getInstance();
            this.menuInputProcessor = NoMenuInputProcessor.getInstance();
            this.menuForm = ScrollSelectionForm.getNullScrollSelectionForm();
            this.formPaintable = NullPaintable.getInstance();
            this.openMenuPaintable = NullPaintable.getInstance();
            this.menuPaintable = NullPaintable.getInstance();
            this.currentTouchInputFactory = NoButtonsTouchInputFactory.getInstance();
            this.colorFillPaintable = ColorFillPaintableFactory.getInstance().getInstance(this.basicColorFactory.BLACK, true);
            this.baseGameStatistics = GameStatisticsFactory.getInstance();
            this.primaryPlayerQueue = PrimaryPlayerQueueFactory.getInstance();
            this.secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance();
            this.BUILD_GAME = "buildGame";
            this.gameTypeFactory = GameTypeFactory.getInstance();
            this.screenCapture = ScreenCaptureFactory.getInstance();
            this.basicMotionGesturesHandler = BasicMotionGesturesHandler.getInstance();
            this.gameKeyEventHandler = GameKeyEventHandler.getInstance();
            this.progressPaintable = ProgressCanvasFactory.getLazyInstance();
            this.gameCanvasStartListener = NullDemoPaintable.NULL_DEMO_PAINTABLE;
            this.rawGameInputProcessor = new GameCanvasInputProcessor(this);
            this.rawInputProcessor = new FormInputProcessor(this);
            this.inputProcessor = this.getRawGameInputProcessor();
            this.YIELD_SLEEP = 100;
        }
    

        public this(CommandListener commandListener, AllBinaryGameLayerManager gameLayerManager, HighScoresFactoryInterface highScoresFactoryInterface, BasicBuildGameInitializerFactory gameInitializationInterfaceFactoryInterface, bool buffered) : base(commandListener, CanvasStrings.getInstance().EMPTY_CHILD_NAME_LIST, true)
        {
            this.jfields_AllBinaryGameCanvas();
        
        this.highScoresHelper = highScoresFactoryInterface.createHighScoresHelper();
        this.gameInitializationInterfaceFactoryInterface = gameInitializationInterfaceFactoryInterface;
        this.init(gameLayerManager, buffered);
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        if ((JR.same(this.gameLayerManager.getGameInfo().getGameType(), this.gameTypeFactory.BOT)) || (JR.same(this.gameLayerManager.getGameInfo().getGameType(), this.gameTypeFactory.NONE)))
        {
            this.gameBehavior = DemoGameBehavior.getInstance();
            this.menuBehavior = BaseMenuBehavior.getInstance();
        }
        else
        {
            this.gameBehavior = BaseGameBehavior.getInstance();
            this.menuBehavior = this.getInGameMenuBehavior();
        }
        this.initPopupMenu();
        this.initMenu();
        this.initSpecialPaint();
        DisplayChangeEventHandler.getInstance().addListenerInterface(this);
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        {
            Font font = graphics.getFont();
            this.logUtil.putF(JR.toString(new StringMaker().append_(this.commonStrings.START).append_(this.canvasStrings.FD_WIDTH).appendint(MyFontProcessor.defaultCharWidth(font)).append_(this.canvasStrings.FD_HEIGHT).appendint(font.getHeight())), this, this.canvasStrings.UPDATE_MEASUREMENT);
            this.fontHeightP = font.getHeight();
            this.myFormUtil.updateMeasurement(graphics);
            Rectangle popupMenuRectangle = this.myFormUtil.getPopupMenuRectangle();
            BasicPopupMenuPaintable basicPopupMenuPaintable = (((BasicPopupMenuPaintable)(Object)(this.getOpenMenuPaintable())));
            basicPopupMenuPaintable.init(popupMenuRectangle);
            if (!JR.same(this.getPopupMenuInputProcessor(), NoMenuInputProcessor.getInstance()))
            {
                PopupMenuInputProcessor popupMenuInputProcessor = (((PopupMenuInputProcessor)(Object)(this.getPopupMenuInputProcessor())));
                popupMenuInputProcessor.init(popupMenuRectangle);
            }
            this.myFontProcessor = MyFontProcessor.getInstance();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
        }
        }
    

        public virtual BaseMenuBehavior getInGameMenuBehavior()
        {
        return InGameMenuBehavior.getInstance();
        }
    

        public override void setCurrentThread()
        {
        if (J2MEUtil.isHTML())
        {
            base.setCurrentThreadFake();
        }
        else
        {
            base.setCurrentThread();
        }
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
        {
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_(this.commonStrings.START).append_(JR.toString(DisplayInfoSingleton.getInstance()))), this, this.canvasStrings.UPDATE_MEASUREMENT);
            this.myFontProcessor = this.updateMyFontProcessor;
            this.menuBehavior.onDisplayChangeEvent(this, displayChangeEvent);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
        }
        }
    

        public virtual void updateMenuFromEvent(DisplayChangeEvent displayChangeEvent)
        {
        FormType formType = FormTypeFactory.getInstance().getFormType();
        Rectangle rectangle = this.formUtil.createFormRectangle();
        this.menuForm.init(rectangle, formType);
        if (!JR.same(this.currentTouchInputFactory, NoButtonsTouchInputFactory.getInstance()))
        {
            this.touchButtonFactory.toggle(this.isPaused(), this.currentTouchInputFactory.getList());
        }
        this.myFontProcessor = this.updateMyFontProcessor;
        }
    

        public override void processSleep()
        {
        base.processSleep();
        if (AllBinaryMediaManager.update())
        {
            if (!(this.primaryPlayerQueue.process()))
            {
                this.secondaryPlayerQueue.process();
            }
        }
        if (this.menuInputProcessor.processInputList() != (-1))
        {
            this.runnableCanvasRefreshHelper.process();
        }
        }
    

        public virtual void initPopupMenu()
        {
        if (JR.same(this.popupMenuInputProcessor, NoMenuInputProcessor.getInstance()))
        {
            Features features = Features.getInstance();
            Rectangle popupMenuRectangle = this.myFormUtil.getPopupMenuRectangle();
            if (features.isFeature(this.touchFeatureFactory.TOUCH_ENABLED))
            {
                this.setOpenMenuPaintable(new BasicPopupMenuPaintable(popupMenuRectangle, this.gameLayerManager.getBackgroundBasicColor(), this.gameLayerManager.getForegroundBasicColor()));
                this.setPopupMenuInputProcessor(new PopupMenuInputProcessor(new BasicArrayListD(), -1, this, popupMenuRectangle));
            }
        }
        else
        {
        }
        }
    

        public virtual void initMenu()
        {
        {
            this.menuBehavior.initMenu(this);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initMenu", e);
        }
        }
    

        public virtual void initMenu2()
        {
        this.closeMenu();
        FormType formType = FormTypeFactory.getInstance().getFormType();
        GameLimitedCommandTextItemArrayFactory gameLimitedCommandTextItemArrayFactory = GameLimitedCommandTextItemArrayFactory.getInstance();
        CommandTextItemArrayFactory commandTextItemArrayFactory = gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory();
        ABCustomItem[] items = commandTextItemArrayFactory.getInstance(this.getCommandStack(), this.gameLayerManager.getBackgroundBasicColor(), this.gameLayerManager.getForegroundBasicColor());
        Rectangle rectangle = this.formUtil.createFormRectangle();
        this.setMenuForm(CommandCurrentSelectionFormFactory.getInstance(StringUtil.getInstance().EMPTY_STRING, items, rectangle, formType, 25, false, this.gameLayerManager.getBackgroundBasicColor(), this.gameLayerManager.getForegroundBasicColor()));
        ScrollSelectionForm scrollSelectionForm = this.getMenuForm();
        Features features = Features.getInstance();
        if (features.isFeature(this.touchFeatureFactory.TOUCH_ENABLED))
        {
            this.mainMenuInputProcessor = new PopupCommandFormInputProcessor(new BasicArrayListD(), -1, this, scrollSelectionForm, ((PopupMenuInputProcessor)(Object)(this.getPopupMenuInputProcessor())));
        }
        else
        {
        }
        this.setMenuInputProcessor(this.getPopupMenuInputProcessor());
        if (!JR.same(scrollSelectionForm, ScrollSelectionFormNoneFactory.getInstance()))
        {
            this.setFormPaintable(new FormPaintable(scrollSelectionForm));
        }
        else
        {
        }
        this.closeMenu();
        }
    

        public virtual void updateMenu()
        {
        {
            this.menuBehavior.updateMenu(this);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initMenu", e);
        }
        }
    

        public virtual void updateMenu2()
        {
        ScrollSelectionForm scrollSelectionForm = this.getMenuForm();
        scrollSelectionForm.deleteAll();
        GameLimitedCommandTextItemArrayFactory gameLimitedCommandTextItemArrayFactory = GameLimitedCommandTextItemArrayFactory.getInstance();
        CommandTextItemArrayFactory commandTextItemArrayFactory = gameLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory();
        ABCustomItem[] items = commandTextItemArrayFactory.getInstance(this.getCommandStack(), this.gameLayerManager.getBackgroundBasicColor(), this.gameLayerManager.getForegroundBasicColor());
        int32 size = ((int32)items.Count);
        for (int32 index = 0; index < size; index++)
        {
            scrollSelectionForm.append_(items[index]);
        }
        FormType formType = FormTypeFactory.getInstance().getFormType();
        Rectangle rectangle = this.formUtil.createFormRectangle();
        scrollSelectionForm.init(rectangle, formType);
        }
    

        public override void pause()
        {
        this.gameBehavior.pause(this);
        this.closeMenu();
        base.pause();
        this.touchButtonFactory.toggle(this.isPaused(), BasicArrayListUtil.getInstance().getImmutableInstance());
        this.tsUtil.gc();
        }
    

        public override void unPause()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.gameStrings.UNPAUSE);
        this.closeMenu();
        this.tsUtil.gc();
        base.unPause();
        this.touchButtonFactory.toggle(this.isPaused(), BasicArrayListUtil.getInstance().getImmutableInstance());
        this.gameBehavior.unPause(this);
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
    

        public virtual void popupMenu()
        {
        this.menuBehavior.popupMenu(this);
        }
    

        public virtual void popupMenu2()
        {
        this.primaryPlayerQueue.add(SelectSound.getInstance());
        this.setMenuPaintable(this.getFormPaintable());
        this.setMenuInputProcessor(this.mainMenuInputProcessor);
        this.basicMotionGesturesHandler.addListenerInterface(this.mainMenuInputProcessor);
        this.gameKeyEventHandler.addListener(this.mainMenuInputProcessor);
        }
    

        public virtual void toggleMenu()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.gameStrings.TOGGLE_MENU);
        if (JR.same(this.getMenuPaintable(), this.getOpenMenuPaintable()))
        {
            this.pause();
            this.updateMenu();
            this.popupMenu();
        }
        else if (JR.same(this.getMenuPaintable(), this.getFormPaintable()))
        {
            this.primaryPlayerQueue.add(SelectSound.getInstance());
            this.unPause();
        }
        }
    

        public virtual void closeMenu()
        {
        this.menuBehavior.closeMenu(this);
        }
    

        public virtual void closeMenu2()
        {
        this.setMenuPaintable(this.getOpenMenuPaintable());
        this.basicMotionGesturesHandler.removeListener(this.mainMenuInputProcessor);
        this.gameKeyEventHandler.removeListener(this.mainMenuInputProcessor);
        this.setMenuInputProcessor(this.getPopupMenuInputProcessor());
        }
    

        public virtual void open()
        {
        this.basicMotionGesturesHandler.addListenerInterface(this.menuInputProcessor);
        this.gameKeyEventHandler.addListener(this.menuInputProcessor);
        }
    

        public virtual void close()
        {
        this.basicMotionGesturesHandler.removeListener(this.menuInputProcessor);
        this.gameKeyEventHandler.removeListener(this.menuInputProcessor);
        this.primaryPlayerQueue.clear();
        this.secondaryPlayerQueue.clear();
        }
    

        public virtual void processorInit()
        {
        this.setMainStateProcessor(Processor.getInstance());
        this.setProcessGameProcessorInit();
        }
    

        public virtual void setProcessGameProcessorInit()
        {
        this.setProcessGameProcessor(new GameProcessor(this));
        }
    

        public virtual void initSpecialPaint()
        {
        this.menuBehavior.initSpecialPaint(this);
        }
    

        public void init(AllBinaryGameLayerManager gameLayerManager, bool buffered)
        {
        this.gameStateTimeHelper.setStartTimeTNT();
        this.setHighScoreSubmitted(false);
        this.setLayerManager(gameLayerManager);
        if (!(buffered))
        {
            String BUFF_MESSAGE = "XXX Not Buffering Causes Concurrency Issues XXX";
            this.logUtil.putF(BUFF_MESSAGE, this, this.commonStrings.CONSTRUCTOR);
        }
        else
        {
            { JR.Throw(new JException("Buffering is disabled")); return; }
        }
        this.setGameInputProcessor(Processor.getInstance());
        Features features = Features.getInstance();
        if (features.isFeature(GameFeatureFactory.getInstance().CHEATING))
        {
            this.isCheating = true;
            this.cheatProcessor = new CheatGameInputProcessor(this);
            this.gameKeyEventHandler.addListener(this.cheatProcessor);
        }
        else
        {
            this.isCheating = false;
            this.cheatProcessor = NoPlayerGameInput.getInstance();
        }
        this.realEndGameProcessor = new EndGameProcessor(this);
        this.setEndGameProcessor(Processor.getInstance());
        this.realStartIntermissionProcessor = new StartIntermissionProcessor(this);
        this.startIntermissionProcessor = Processor.getInstance();
        this.setEndGameStatePaintable(new EndGamePaintable(this));
        this.setEndGamePaintable(NullPaintable.getInstance());
        this.setIntermissionPaintable(NullPaintable.getInstance());
        this.getStartIntermissionInterface().setListener(this);
        }
    

        public virtual void notifyIntermission(bool enable)
        {
        if (enable)
        {
            this.startIntermissionProcessor = this.realStartIntermissionProcessor;
        }
        else
        {
            this.startIntermissionProcessor = Processor.getInstance();
        }
        if (enable)
        {
            this.setIntermissionPaintable(this.getStartIntermissionPaintable());
        }
        else
        {
            this.setIntermissionPaintable(NullPaintable.getInstance());
        }
        }
    

        public virtual void mediaInit()
        {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
        }
    

        public virtual void initConfigurable(AbeClientInformationInterface abeClientInformation)
        {
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.addNormalPortion(50, "Setting Configurables");
        GameInitializationUtil.getInstance().initGame(abeClientInformation, this, this.gameInitializationInterfaceFactoryInterface);
        GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
        ChangedGameFeatureListener changedGameFeatureListener = ChangedGameFeatureListener.getInstance();
        if (changedGameFeatureListener.isChangedFeature(gameFeatureFactory.SOUND))
        {
            Features features = Features.getInstance();
            this.logUtil.putF(JR.toString(new StringMaker().append_("Sound Changing To: ").appendboolean(features.isFeature(gameFeatureFactory.SOUND))), this, "initConfigurable");
            this.mediaInit();
            changedGameFeatureListener.remove(gameFeatureFactory.SOUND);
        }
        SensorFeatureFactory sensorFeatureFactory = SensorFeatureFactory.getInstance();
        if ((changedGameFeatureListener.isChangedFeature(sensorFeatureFactory.ORIENTATION_SENSORS) || changedGameFeatureListener.isChangedFeature(sensorFeatureFactory.NO_ORIENTATION)) || changedGameFeatureListener.isChangedFeature(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS))
        {
            changedGameFeatureListener.remove(sensorFeatureFactory.NO_ORIENTATION);
            changedGameFeatureListener.remove(sensorFeatureFactory.ORIENTATION_SENSORS);
            changedGameFeatureListener.remove(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS);
        }
        ResourceLoadingLevelFactory resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance();
        this.loadResourceLoadingLevel(resourceLoadingLevelFactory.LOAD_GAME);
        }
    

        public virtual void initApp(AbeClientInformationInterface abeClientInformation)
        {
        this.initConfigurable(abeClientInformation);
        this.processorInit();
        this.sensorGameUpdateProcessor.process(this.gameLayerManager);
        this.sensorGameUpdateProcessor.sendNotifications(this.gameLayerManager);
        this.initTouch();
        }
    

        public virtual void initTouch()
        {
        GameInitializedEvent gameInitializedEvent = GameInitializationUtil.getInstance().EVENT;
        ResourceLoadingLevelFactory resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance();
        gameInitializedEvent.setResourceLoadingLevel(resourceLoadingLevelFactory.LOAD_TOUCH);
        GameInitializedEventHandler.getInstance().fireEvent(gameInitializedEvent);
        this.touchButtonFactory.defaultList();
        this.updateTouch();
        this.postInitTouch();
        }
    

        public virtual void updateCurrentTouchInputFactory(BaseTouchInput nextTouchInput)
        {
        if (!JR.same(nextTouchInput, this.currentTouchInputFactory))
        {
            this.currentTouchInputFactory = nextTouchInput;
            PreLogUtil.put(JR.toString(this.currentTouchInputFactory), this, this.gameInputStrings.UDPATE_CURRENT_TOUCH_INPUT_FACTORY);
            this.touchButtonFactory.toggle(this.isPaused(), this.currentTouchInputFactory.getList());
        }
        }
    

        public virtual void updateTouch()
        {
        this.gameBehavior.updateTouch(this);
        }
    

        public virtual void updateTouch2()
        {
        Features features = Features.getInstance();
        if (features.isFeature(this.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS))
        {
            if ((this.gameLayerManager.getGameInfo().getCurrentLevel() - this.getStartLevel()) == 1)
            {
                this.setTouchPaintableP(NullPaintable.getInstance());
            }
        }
        }
    

        public virtual void postInitTouch()
        {
        this.setTouchButtonsPaintable(TouchButtonsPaintableFactory.getInstance(this.gameLayerManager.getForegroundBasicColor()));
        this.updateScreenButtonPaintable();
        }
    

        public override void initCommands(CommandListener cmdListener)
        {
        this.removeAllCommands();
        this.addCommands();
        this.setCommandListener(cmdListener);
        }
    

        public virtual void addCommands()
        {
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        MyCommandsFactory myCommandsFactory = MyCommandsFactory.getInstance();
        if (DebugFactory.getInstance() != NoDebug.getInstance())
        {
            this.addCommand(gameCommandsFactory.START_TRACE);
        }
        this.addCommand(gameCommandsFactory.RESTART_COMMAND);
        this.addCommand(myCommandsFactory.PAUSE_COMMAND);
        this.addCommand(gameCommandsFactory.QUIT_COMMAND);
        bool isOverScan = OperatingSystemFactory.getInstance().getOperatingSystemInstance().isOverScan();
        if (J2MEUtil.isHTML())
        {
        }
        else if (SWTUtil.isSWT)
        {
        }
        else if (!(isOverScan))
        {
            if (TouchScreenFactory.getInstance().isTouch() && new InGameFeatures().isAny())
            {
                this.addCommand(InGameOptionsForm.DISPLAY);
            }
            this.addCommand(gameCommandsFactory.SAVE);
            this.addCommand(gameCommandsFactory.DISPLAY_LOAD_FORM);
        }
        }
    

        public virtual void itemStateChanged(LcduiItem item)
        {
        {
            String itemLabel = item.getLabel();
            this.logUtil.putF(JR.toString(new StringMaker().append_(this.commonLabels.ITEM_LABEL).append_(itemLabel)), this, "itemStateChanged");
            if ((item is ChoiceGroup))
            {
                GameFeatureUtil gameFeatureUtil = GameFeatureUtil.getInstance();
                if (gameFeatureUtil.isExclusive(itemLabel))
                {
                    gameFeatureUtil.updateExclusiveForChoiceGroup(((ChoiceGroup)(Object)(item)));
                }
                else
                {
                    gameFeatureUtil.updateMultiple(((ChoiceGroup)(Object)(item)));
                }
            }
            this.sensorGameUpdateProcessor.process(this.gameLayerManager);
            this.updateTouch();
            this.updateScreenButtonPaintable();
            this.sensorGameUpdateProcessor.sendNotifications(this.gameLayerManager);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "itemStateChanged", e);
        }
        }
    

        public virtual void updateScreenButtonPaintable()
        {
        this.gameBehavior.updateScreenButtonPaintable(this);
        }
    

        public virtual void updateScreenButtonPaintable2()
        {
        Features features = Features.getInstance();
        if (features.isFeature(this.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS))
        {
            this.setTouchPaintableP(this.getTouchButtonsPaintable());
            this.setStartLevel(this.gameLayerManager.getGameInfo().getCurrentLevel());
        }
        else if (features.isFeature(this.touchFeatureFactory.SHOW_SCREEN_BUTTONS))
        {
            this.setTouchPaintableP(this.getTouchButtonsPaintable());
        }
        else if (features.isFeature(this.touchFeatureFactory.HIDE_SCREEN_BUTTONS))
        {
            this.setTouchPaintableP(NullPaintable.getInstance());
        }
        else
        {
            this.setTouchPaintableP(NullPaintable.getInstance());
        }
        }
    

        public virtual AllBinaryGameLayerManager getLayerManager()
        {
        return this.gameLayerManager;
        }
    

        public virtual void setLayerManager(AllBinaryGameLayerManager layerManager)
        {
        this.gameLayerManager = layerManager;
        }
    

        public virtual bool isGameOver()
        {
        return this.gameOver;
        }
    

        public virtual void setGameOver(bool gameOver)
        {
        this.gameOver = gameOver;
        }
    

        public virtual void processGameOver()
        {
        PreLogUtil.put(this.commonStrings.START, this, this.gameStrings.SET_GAME_OVER);
        this.setGameOver(true);
        this.removePauseCommand();
        this.setGameState(this.gameStateFactory.SHOW_END_RESULT_GAME_STATE);
        this.setEndGamePaintable(this.getEndGameStatePaintable());
        }
    

        public virtual bool isHighScoreSubmitted()
        {
        return this.highScoreSubmitted;
        }
    

        public virtual void setHighScoreSubmitted(bool highScoreSubmitted)
        {
        this.highScoreSubmitted = highScoreSubmitted;
        if (highScoreSubmitted)
        {
            this.highScoresHelper.setSelectedHighScores(NullHighScoresSingletonFactory.getInstance());
        }
        this.logUtil.putF(JR.toString(new StringMaker().append_("isHighScoreSubmitted: ").appendboolean(highScoreSubmitted)), this, "setHighScoreSubmitted");
        }
    

        public virtual GameState getGameState()
        {
        return this.gameState;
        }
    

        public virtual void setGameState(GameState gameState)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(this.gameStrings.GAME_STATE).append_(this.stringUtil.toString(gameState))), this, this.gameStrings.SET_GAME_STATE);
        this.gameState = gameState;
        this.gameStateTimeHelper.setStartTimeTNT();
        this.updateEndGameProcessor();
        this.updateGameKeyEventProcessor();
        this.gameBehavior.setGameState(this);
        }
    

        public virtual void updateGameState()
        {
        GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
        gameAdState.processAdState(this.gameState, this.gameLayerManager.getGameInfo().getGameType());
        if (!JR.same(this.gameState, this.gameStateFactory.PLAYING_GAME_STATE))
        {
            gameAdState.processPageAdState();
        }
        }
    

        public void updateGameKeyEventProcessor()
        {
        if ((!JR.same(this.getGameState(), this.gameStateFactory.PLAYING_GAME_STATE)) || this.isCheating)
        {
        }
        else
        {
        }
        }
    

        public virtual void removeAllGameKeyInputListenersOnBuild()
        {
        this.removeAllGameKeyInputListeners();
        }
    

        public virtual void removeAllGameKeyInputListeners()
        {
        this.gameBehavior.removeAllGameKeyInputListeners(this);
        }
    

        public virtual void removeAllGameKeyInputListeners2()
        {
        this.logUtil.putF("Remove PlayerInput Listeners", this, "removeAllGameKeyInputListeners");
        for (int32 index = this.localPlayerGameInputList.size() - 1; index >= 0; index--)
        {
            PlayerGameInput playerGameInput = ((PlayerGameInput)(Object)(this.localPlayerGameInputList.get(index)));
            this.removeKeyInputListener(playerGameInput);
            playerGameInput.removeNonAIInputGameKeyEvents();
        }
        }
    

        public virtual void removeKeyInputListener(PlayerGameInput playerGameInput)
        {
        this.gameKeyEventHandler.removeListener(playerGameInput);
        }
    

        public virtual void updateEndGameProcessor()
        {
        this.gameBehavior.updateEndGameProcessor(this);
        }
    

        public virtual void updateEndGameProcessor2()
        {
        if ((JR.same(this.getGameState(), this.gameStateFactory.SHOW_END_RESULT_GAME_STATE)) || (JR.same(this.getGameState(), this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE)))
        {
            this.setEndGameProcessor(this.realEndGameProcessor);
        }
        else
        {
            this.setEndGameProcessor(Processor.getInstance());
        }
        }
    

        public virtual void buildGameInit(bool isPortion)
        {
        }
    

        public virtual void cleanupGame()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CLEANUP);
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.addNormalPortion(10, "Cleaning Up");
        this.primaryPlayerQueue.clear();
        this.secondaryPlayerQueue.clear();
        GameLevelDisplayChangeEventListenersFactory.getInstance().clear();
        }
    

        public virtual void loadResourceLoadingLevel(ResourceLoadingLevel resourceLoadingLevel)
        {
        GameInitializedEvent gameInitializedEvent = GameInitializationUtil.getInstance().EVENT;
        gameInitializedEvent.setResourceLoadingLevel(resourceLoadingLevel);
        GameInitializedEventHandler.getInstance().fireEvent(gameInitializedEvent);
        }
    

        public virtual void loadResources(int32 level)
        {
        GameInitializedEvent gameInitializedEvent = GameInitializationUtil.getInstance().EVENT;
        gameInitializedEvent.setLevel(level);
        GameInitializedEventHandler.getInstance().fireEvent(gameInitializedEvent);
        }
    

        public virtual void updateColor()
        {
        }
    

        public virtual void buildGame(int32 portion)
        {
        this.screenCapture.endRecording();
        this.screenCapture.startRecording();
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        Features features = Features.getInstance();
        progressCanvas.addNormalPortion(portion, "Generic Build");
        this.removeAllGameKeyInputListenersOnBuild();
        this.updateTouch();
        progressCanvas.addNormalPortion(portion, "High Scores");
        this.highScoresFactoryInterface.fetchHighScores(this.gameLayerManager.getGameInfo(), this.highScoresHelper);
        this.setHighScoresPaintable(NullPaintable.getInstance());
        progressCanvas.addNormalPortion(portion, "Finishing.");
        this.getEndGameInfoP().update(this.getLayerManager().getGameInfo(), this);
        this.isSingleKeyRepeatableProcessing = features.isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS);
        this.setGameOver(false);
        progressCanvas.addNormalPortion(portion, "Finishing..");
        this.updateColor();
        this.getStartIntermissionPaintable().update();
        if (!(this.isRunningInAnotherThread()))
        {
            return;
        }
        progressCanvas.addNormalPortion(portion, "Finishing...");
        if (this.isMainCanvas() || (!(this.isInitialized())))
        {
            if (features.isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND))
            {
                if (this.getCustomCommandListener() != null)
                {
                    progressCanvas.end();
                }
            }
            else
            {
                progressCanvas.end();
            }
            this.setInitialized(true);
        }
        if (JR.same(this.getCustomCommandListener(), NullCommandListener.NULL_COMMAND_LISTENER))
        {
            this.logUtil.putF("Show Game Paintable in DemoCanvas Thread", this, this.BUILD_GAME);
            this.gameCanvasStartListener.showGamePaintable();
        }
        else
        {
            this.logUtil.putF("No GameCanvasStartListener", this, this.BUILD_GAME);
        }
        this.colorFillPaintable.setBasicColorP(this.gameLayerManager.getBackgroundBasicColor());
        this.gameBehavior.buildGame(this);
        }
    

        public virtual void buildGame2()
        {
        PreLogUtil.put(JR.toString(new StringMaker().append_(this.gameInputStrings.ENABLE_PLAYER_GAME_INPUTS).appendint(this.localPlayerGameInputList.size())), this, this.BUILD_GAME);
        PlayerGameInput playerGameInput = null;
        for (int32 index = this.localPlayerGameInputList.size() - 1; index >= 0; index--)
        {
            playerGameInput = ((PlayerGameInput)(Object)(this.localPlayerGameInputList.get(index)));
            PreLogUtil.put(JR.toString(new StringMaker().append_(this.gameInputStrings.ENABLE_PLAYER_GAME_INPUT).append_(JR.toString(playerGameInput))), this, this.BUILD_GAME);
            playerGameInput.removeNonAIInputGameKeyEvents();
            this.addKeyInputListener(playerGameInput);
        }
        }
    

        public virtual void addKeyInputListener(PlayerGameInput playerGameInput)
        {
        GameKeyEventHandler.getInstance().addListenerForPlayer(playerGameInput, playerGameInput.getPlayerInputId());
        }
    

        public virtual void setGameCanvasStartListener(DemoPaintableInterface gameCanvasStartListener)
        {
        this.gameCanvasStartListener = gameCanvasStartListener;
        }
    

        public virtual void loadState()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.LOAD);
        ABHashtable hashtable = this.getLoadStateHashtable();
        if ((hashtable != null) && (hashtable.size() > 0))
        {
            String levelAsString = ((String)(Object)(hashtable.get(((Object)(GameInfo.LEVEL_NAME)))));
            int32 level = JInteger.valueOf(levelAsString).intValue();
            GameInfo gameInfo = this.gameLayerManager.getGameInfo();
            gameInfo.setCurrentLevel(level);
        }
        }
    

        public virtual ABHashtable getLoadStateHashtable()
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(this.commonLabels.START_LABEL).append_(this.stringUtil.toString(this.hashtable))), this, "getLoadStateHashtable");
        return this.hashtable;
        }
    

        public virtual void setLoadStateHashtable(ABHashtable hashtable)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(this.commonLabels.START_LABEL).append_(this.stringUtil.toString(hashtable))), this, "setLoadStateHashtable");
        this.hashtable = hashtable;
        }
    

        public virtual ABHashtable getCurrentStateHashtable()
        {
        ABHashtable hashtable = this.stdUtil.createHashtable();
        int32 level = this.gameLayerManager.getGameInfo().getCurrentLevel();
        hashtable.put(JString.toString(GameInfo.LEVEL_NAME), JInteger.toString(level));
        this.logUtil.putF(JR.toString(new StringMaker().append_("End: ").append_(this.stringUtil.toString(hashtable))), this, "getCurrentStateHashtable");
        return hashtable;
        }
    

        public virtual void paintGameOver(Graphics graphics)
        {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
        }
    

        public override void draw(Graphics graphics)
        {
        this.colorFillPaintable.paint(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor());
        this.gameSpecificPaintable.paint(graphics);
        }
    

        public virtual void clear(Graphics graphics)
        {
        this.colorFillPaintable.paint(graphics);
        }
    

        public override void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        this.baseGameStatistics.nextRefresh();
        this.draw(graphics);
        this.menuPaintable.paint(graphics);
        this.progressPaintable.paint(graphics);
        }
    

        public virtual void paintThreed(Graphics graphics)
        {
        }
    

        public virtual void processEndLevelIntermissionGameState()
        {
        }
    

        public virtual void nonBotPaint(Graphics graphics)
        {
        this.endGamePaintable.paint(graphics);
        this.intermissionPaintable.paint(graphics);
        this.paintIntermission(graphics);
        this.touchPaintable.paint(graphics);
        }
    

        public virtual void paintIntermission(Graphics graphics)
        {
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
        this.inputProcessor.keyPressedByDevice(keyCode, deviceId);
        }
    

        public override void keyRepeatedByDevice(int32 keyCode, int32 deviceId)
        {
        if (this.isSingleKeyRepeatableProcessing)
        {
            this.inputProcessor.keyPressedByDevice(keyCode, deviceId);
        }
        }
    

        public override void keyReleasedByDevice(int32 keyCode, int32 deviceId)
        {
        this.inputProcessor.keyReleasedByDevice(this, keyCode, deviceId);
        }
    

        public virtual void handleRawKey(int32 keyCode, int32 deviceId, bool repeated)
        {
        }
    

        public virtual int32 endProgress(bool isProgress)
        {
        int32 portion = 30;
        if (isProgress && this.isMainCanvas())
        {
            MyCommandsFactory myCommandsFactory = MyCommandsFactory.getInstance();
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            progressCanvas.start();
            this.getCustomCommandListener().commandAction(myCommandsFactory.SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        return portion;
        }
    

        public virtual void processPlayingGame()
        {
        this.cheatProcessor.update();
        this.sensorGameUpdateProcessor.getInputSensor().update();
        this.gameInputProcessor.process();
        this.gameLayerManager.process();
        this.startIntermissionProcessor.process();
        }
    

        public virtual void threadInit()
        {
        }
    

        public virtual void processGame()
        {
        base.process();
        if (AllBinaryMediaManager.update())
        {
            if (!(this.primaryPlayerQueue.process()))
            {
                this.secondaryPlayerQueue.process();
            }
        }
        this.mainStateProcessor.process();
        this.menuInputProcessor.processInputList();
        this.endGameProcessor.process();
        this.baseGameStatistics.nextFrame();
        }
    

        public virtual void notifyDonePainting()
        {
        {
            this.threadObjectUtil.notifyObject(this);
        }
        }
    

        public virtual void shouldWait()
        {
        Features features = Features.getInstance();
        if (AndroidUtil.isAndroid())
        {
        }
        else if (features.isFeature(this.openGLFeatureFactory.OPENGL_2D))
        {
        }
        else
        {
            if (features.isDefault(this.openGLFeatureFactory.OPENGL))
            {
                OpenGLImageSpecificFactory openGLImageSpecificFactory = OpenGLImageSpecificFactory.getInstance();
                while (openGLImageSpecificFactory.updating)
                {
                    Thread.sleep(this.YIELD_SLEEP);
                }
            }
        }
        }
    

        public override void run()
        {
        {
            this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            progressCanvas.addNormalPortion(50, "Game Thread");
            this.setCurrentThread();
            this.setRunning(true);
            if (JR.same(this.getCustomCommandListener(), NullCommandListener.NULL_COMMAND_LISTENER))
            {
                Thread.sleep(this.YIELD_SLEEP);
            }
            this.shouldWait();
            this.threadInit();
            if (JR.same(this.getCustomCommandListener(), NullCommandListener.NULL_COMMAND_LISTENER))
            {
                Thread.sleep(this.YIELD_SLEEP);
            }
            this.open();
            GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
            gameAdState.init();
            gameAdState.setGameIsReady(true);
            this.gameBehavior.run(this);
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
        }
    

        public virtual void run2()
        {
        Features features = Features.getInstance();
        if (features.isDefault(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD) || J2MEUtil.isHTML())
        {
            if (features.isDefault(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD))
            {
                this.logUtil.putF(this.openGLFeatureFactory.OPENGL_AS_GAME_THREAD.getName(), this, this.commonStrings.RUN);
            }
            if (J2MEUtil.isHTML())
            {
                this.logUtil.putF(GraphicsStrings.getInstance().HTML, this, this.commonStrings.RUN);
            }
            CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
            currentDisplayableFactory.setRunnable(this.gameRunnable);
            currentDisplayableFactory.setDisplayable(this);
            OpenGLThreadUtil.getInstance().onResume();
        }
        else if (features.isDefault(this.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS))
        {
            this.logUtil.putF(this.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName(), this, this.commonStrings.RUN);
            OpenGLThreadUtil.getInstance().onResume();
            while (this.isRunning())
            {
                this.run3();
            }
            this.end();
        }
        else
        {
            this.logUtil.putF("this thread", this, this.commonStrings.RUN);
            while (this.isRunning())
            {
                this.run3();
            }
            this.end();
        }
        }
    

        public virtual void run3()
        {
        this.loopTimeHelper.setStartTime(this.gameTickTimeDelayHelper.setStartTime());
        this.gameTickDisplayInfoSingleton.update();
        this.processGame();
        this.processLoopSleep();
        }
    

        public override void setRunning(bool running)
        {
        base.setRunning(running);
        {
            Features features = Features.getInstance();
            if (running)
            {
            }
            else
            {
                if (features.isDefault(this.openGLFeatureFactory.OPENGL) || SWTUtil.isSWT)
                {
                    if (!JR.same(this.gameLayerManager.getGameInfo().getGameType(), this.gameTypeFactory.BOT))
                    {
                        CurrentDisplayableFactory currentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                        currentDisplayableFactory.clearRunnable();
                    }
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
        this.screenCapture.endRecording();
        this.baseGameStatistics.add(JR.toString(new StringMaker().append_(JR.toString(this.baseGameStatistics)).append_(CommonSeps.getInstance().NEW_LINE)));
        this.baseGameStatistics.init();
        this.gameKeyEventHandler.removeListener(this.cheatProcessor);
        this.close();
        this.removeAllGameKeyInputListeners();
        this.endGameThread();
        }
    

        public virtual void endGameThread()
        {
        DisplayChangeEventHandler.getInstance().removeListener(this);
        GameLevelDisplayChangeEventListenersFactory.getInstance().clear();
        GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
        gameAdState.notPlayingAdState();
        }
    

        public virtual HighScore createHighScore(int64 score)
        {
        GameInfo gameInfo = this.gameLayerManager.getGameInfo();
        return new HighScore(0, "NONE", new GameInfo(gameInfo.getGameType(), gameInfo.getGameMode(), PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, 0, 0), score);
        }
    

        public virtual void setHighScore(AbeClientInformationInterface abeClientInformation, String name, int64 score, bool autoSubmit, bool isLast)
        {
        this.gameBehavior.setHighScore(abeClientInformation, this, name, score, autoSubmit, isLast);
        }
    

        public virtual void setHighScore2(AbeClientInformationInterface abeClientInformation, String name, int64 score, bool autoSubmit, bool isLast)
        {
        HighScore highScore = this.createHighScore(score);
        HighScoreTextBox textBox = new HighScoreTextBox(this.highScoresFactoryInterface, this.highScoresHelper, abeClientInformation, this.gameLayerManager.getGameInfo(), this.getCustomCommandListener(), name, highScore, this.gameLayerManager.getBackgroundBasicColor(), this.gameLayerManager.getForegroundBasicColor());
        if (isLast)
        {
            this.getCustomCommandListener().commandAction(GameCommandsFactory.getInstance().SET_MENU_DISPLAYABLE, textBox);
        }
        if (autoSubmit)
        {
            SecondaryThreadPool.getInstance().runTask(new SaveHighScoreRunnable(isLast, textBox));
        }
        }
    

        public virtual TimeDelayHelper getGameStateTimeHelper()
        {
        return this.gameStateTimeHelper;
        }
    

        public virtual void setInitialized(bool initialized)
        {
        this.initialized = initialized;
        }
    

        public virtual bool isInitialized()
        {
        return this.initialized;
        }
    

        public virtual int32 getSourceId()
        {
        return AllBinaryGameCanvas.id;
        }
    

        public virtual void setProgressPaintable(PaintableInterface paintable)
        {
        this.progressPaintable = paintable;
        }
    

        public virtual IntermissionInterface getStartIntermissionInterface()
        {
        return this.startIntermissionInterface;
        }
    

        public virtual IntermissionInterface getEndLevelIntermissionInterface()
        {
        return this.endLevelIntermissionInterface;
        }
    

        public virtual void setTouchPaintableP(Paintable paintable)
        {
        this.touchPaintable = paintable;
        }
    

        public virtual Paintable getTouchPaintableP()
        {
        return this.touchPaintable;
        }
    

        public virtual void setEndGamePaintable(Paintable endGamePaintable)
        {
        this.endGamePaintable = endGamePaintable;
        }
    

        public virtual Paintable getEndGamePaintable()
        {
        return this.endGamePaintable;
        }
    

        public virtual void setIntermissionPaintable(Paintable intermissionPaintable)
        {
        this.intermissionPaintable = intermissionPaintable;
        }
    

        public virtual Paintable getIntermissionPaintable()
        {
        return this.intermissionPaintable;
        }
    

        public virtual EndGameInfo getEndGameInfoP()
        {
        return this.endGameInfo;
        }
    

        public virtual void setHighScoresPaintable(Paintable highScoresPaintable)
        {
        this.highScoresPaintable = highScoresPaintable;
        }
    

        public virtual Paintable getHighScoresPaintable()
        {
        return this.highScoresPaintable;
        }
    

        public virtual HighScoresPaintable getRealHighScoresPaintable()
        {
        return this.realHighScoresPaintable;
        }
    

        public virtual void clearPlayerGameInputList()
        {
        PlayerGameInput playerGameInput = null;
        for (int32 index = this.localPlayerGameInputList.size() - 1; index >= 0; index--)
        {
            playerGameInput = ((PlayerGameInput)(Object)(this.localPlayerGameInputList.get(index)));
            this.gameKeyEventHandler.removeListener(playerGameInput);
        }
        this.localPlayerGameInputList.clear();
        }
    

        public virtual void addPlayerGameInput(PlayerGameInput playerGameInput)
        {
        this.localPlayerGameInputList.add(playerGameInput);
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
    

        public virtual int32 getStartLevel()
        {
        return this.startLevel;
        }
    

        public virtual void setStartLevel(int32 startLevel)
        {
        this.startLevel = startLevel;
        }
    

        public virtual void setTouchButtonsPaintable(Paintable touchButtonsPaintable)
        {
        this.touchButtonsPaintable = touchButtonsPaintable;
        }
    

        public virtual Paintable getTouchButtonsPaintable()
        {
        return this.touchButtonsPaintable;
        }
    

        public virtual void setGameInputProcessor(Processor gameInputProcessor)
        {
        this.gameInputProcessor = gameInputProcessor;
        }
    

        public virtual Processor getGameInputProcessor()
        {
        return this.gameInputProcessor;
        }
    

        public virtual void setEndGameProcessor(Processor endGameProcessor)
        {
        this.endGameProcessor = endGameProcessor;
        }
    

        public virtual Processor getEndGameProcessor()
        {
        return this.endGameProcessor;
        }
    

        public virtual void setEndGameStatePaintable(Paintable endGameStatePaintable)
        {
        this.endGameStatePaintable = endGameStatePaintable;
        }
    

        public virtual Paintable getEndGameStatePaintable()
        {
        return this.endGameStatePaintable;
        }
    

        public virtual void setNonBotPaintableP(Paintable nonBotPaintable)
        {
        this.nonBotPaintable = nonBotPaintable;
        }
    

        public virtual Paintable getNonBotPaintableP()
        {
        return this.nonBotPaintable;
        }
    

        public virtual void setStartIntermissionPaintable(InitUpdatePaintable startIntermissionPaintable)
        {
        this.startIntermissionPaintable = startIntermissionPaintable;
        }
    

        public virtual InitUpdatePaintable getStartIntermissionPaintable()
        {
        return this.startIntermissionPaintable;
        }
    

        public virtual void setMainStateProcessor(Processor mainStateProcessor)
        {
        this.mainStateProcessor = mainStateProcessor;
        }
    

        public virtual Processor getMainStateProcessor()
        {
        return this.mainStateProcessor;
        }
    

        public virtual void setProcessGameProcessor(Processor processGameProcessor)
        {
        this.processGameProcessor = processGameProcessor;
        }
    

        public virtual Processor getProcessGameProcessor()
        {
        return this.processGameProcessor;
        }
    

        public virtual void setOpenMenuPaintable(Paintable openMenuPaintable)
        {
        this.openMenuPaintable = openMenuPaintable;
        }
    

        public virtual Paintable getOpenMenuPaintable()
        {
        return this.openMenuPaintable;
        }
    

        public virtual void setPopupMenuInputProcessor(BasicMenuInputProcessor popupMenuInputProcessor)
        {
        this.popupMenuInputProcessor = popupMenuInputProcessor;
        }
    

        public virtual BasicMenuInputProcessor getPopupMenuInputProcessor()
        {
        return this.popupMenuInputProcessor;
        }
    

        public virtual SensorGameUpdateProcessor getSensorGameUpdateProcessor()
        {
        return this.sensorGameUpdateProcessor;
        }
    

        public virtual InputProcessor getRawGameInputProcessor()
        {
        return this.rawGameInputProcessor;
        }
    

        public virtual InputProcessor getRawInputProcessor()
        {
        return this.rawInputProcessor;
        }
    

        public virtual void setInputProcessor(InputProcessor inputProcessor)
        {
        this.inputProcessor = inputProcessor;
        }
    

        public virtual InputProcessor getInputProcessor()
        {
        return this.inputProcessor;
        }
    

        public virtual void setMenuPaintable(Paintable menuPaintable)
        {
        this.menuPaintable = menuPaintable;
        }
    

        public virtual Paintable getMenuPaintable()
        {
        return this.menuPaintable;
        }
    

        public void setFormPaintable(Paintable formPaintable)
        {
        this.formPaintable = formPaintable;
        }
    

        public virtual Paintable getFormPaintable()
        {
        return this.formPaintable;
        }
    

        public virtual void setGameSpecificPaintableP(Paintable gameSpecificPaintable)
        {
        this.gameSpecificPaintable = gameSpecificPaintable;
        }
    

        public virtual Paintable getGameSpecificPaintableP()
        {
        return this.gameSpecificPaintable;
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
    

        public override int32 getType()
        {
        return AllBinaryGameCanvas.TYPE;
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

