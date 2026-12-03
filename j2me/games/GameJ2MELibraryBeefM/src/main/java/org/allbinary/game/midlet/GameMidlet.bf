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

    public class GameMidlet : ProgressMidlet, CommandListener
    {
        public EnumerationUtil enumerationUtil;
        public BasicColorFactory basicColorFactory;
        public Features features;
        public MidletStrings midletStrings;
        public MyCommandsFactory myCommandsFactory;
        public GameStrings gameStrings;
        public GameAdStateFactory gameAdStateFactory;
        public GameStateFactory gameStateFactory;
        public TsUtil tsUtil;
        public String DISPLAYABLE;
        public String COMMAND_NAME;
        public String NO_COMMAND;
        public String NO_DISPLAYABLE;
        public String COMMAND_ACTION;
        public String PAUSE_APP_BACKGROUND;
        public String UN_PAUSE_APP_BACKGROUND;
        public AboutCommandProcessor aboutCommandProcessor;
        public WebCommandProcessor webCommandProcessor;
        public GameMidletStateFactory gameMidletStateFactory;
        public TimeDelayHelper gameStartTimeHelper;
        public FullScreenUtil fullScreenUtil;
        public DebugInterface debugInterface;
        public GameCanvasRunnableInterface allbinaryGameCanvasRunnableInterface;
        public Thread thread;
        public CommandForm loadGameForm;
        public bool isFullScreen;
        public bool resized;
        public bool startedBefore;

        public void jfields_GameMidlet()
        {
            this.enumerationUtil = EnumerationUtil.getInstance();
            this.basicColorFactory = BasicColorFactory.getInstance();
            this.features = Features.getInstance();
            this.midletStrings = MidletStrings.getInstance();
            this.myCommandsFactory = MyCommandsFactory.getInstance();
            this.gameStrings = GameStrings.getInstance();
            this.gameAdStateFactory = GameAdStateFactory.getInstance();
            this.gameStateFactory = GameStateFactory.getInstance();
            this.tsUtil = TsUtil.getInstance();
            this.DISPLAYABLE = " Displayable: ";
            this.COMMAND_NAME = "command Name/Label: ";
            this.NO_COMMAND = "No Command";
            this.NO_DISPLAYABLE = "No Displayable";
            this.COMMAND_ACTION = JR.toString(new StringMaker().append_("GameMidlet::").append_(this.midletStrings.COMMAND_ACTION));
            this.PAUSE_APP_BACKGROUND = "pauseAppBackground";
            this.UN_PAUSE_APP_BACKGROUND = "unPauseAppBackground";
            this.aboutCommandProcessor = AboutCommandProcessor.getInstance();
            this.webCommandProcessor = WebCommandProcessor.getInstance();
            this.gameMidletStateFactory = GameMidletStateFactory.getInstance();
            this.gameStartTimeHelper = new TimeDelayHelper(240);
            this.fullScreenUtil = FullScreenUtil.getInstance();
            this.allbinaryGameCanvasRunnableInterface = NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE;
            this.thread = NullThread.NULL_THREAD;
            this.startedBefore = false;
        }
    

        public this(ClientInformationFactory clientInformationFactory) : base(clientInformationFactory)
        {
            this.jfields_GameMidlet();
        
        SmallIntegerSingletonFactory.getInstance().initWithRange(0x291, 6);
        this.loadGameForm = CommandForm.getNullCommandForm();
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.init(this);
        GameFeatureEventHandler.getInstance().addListenerInterface(ChangedGameFeatureListener.getInstance());
        GamePersistanceSingleton.getInstance().clear();
        this.debugInterface = DebugFactory.getInstance();
        this.init();
        }
    

        public virtual void init()
        {
        }
    

        public virtual void setDemo()
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual void createGame()
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual void mediaShutdown()
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual void stopAll()
        {
        }
    

        public override void pauseApp()
        {
        this.pauseAppBackground(true);
        GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
        gameAdState.getAdvertisements().stopAll();
        }
    

        public virtual void pauseAppBackground(bool background)
        {
        this.logUtil.putF(this.commonStrings.START, this, this.PAUSE_APP_BACKGROUND);
        if (!JR.same(this.allbinaryGameCanvasRunnableInterface, NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE))
        {
            this.allbinaryGameCanvasRunnableInterface.pause();
        }
        else
        {
            this.logUtil.putF("<<<<<< Null", this, this.PAUSE_APP_BACKGROUND);
        }
        AllBinarySensorManager.getInstance().shutdown();
        }
    

        public virtual void unPauseApp()
        {
        this.unPauseAppBackground(true);
        GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
        gameAdState.getAdvertisements().startAll();
        }
    

        public virtual void unPauseAppBackground(bool background)
        {
        this.logUtil.putF(this.commonStrings.START, this, this.UN_PAUSE_APP_BACKGROUND);
        AllBinarySensorManager.getInstance().init();
        GameCanvasRunnableInterface gameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
        if (!JR.same(gameCanvasRunnableInterface, NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE))
        {
            gameCanvasRunnableInterface.unPause();
        }
        else
        {
            this.logUtil.putF("<<<<<< Null", this, this.UN_PAUSE_APP_BACKGROUND);
        }
        }
    

        public override void destroyAppInRunnable(bool unconditional, bool isProgress)
        {
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        if (isProgress)
        {
            progressCanvas.start();
            this.commandAction(this.myCommandsFactory.SET_DISPLAYABLE, progressCanvas);
        }
        this.destroyApp(unconditional);
        if (isProgress)
        {
            progressCanvas.end();
        }
        }
    

        public override void destroyApp(bool unconditional)
        {
        String METHOD_NAME = "GameMidlet::destroyApp";
        {
            PreLogUtil.put(JR.toString(GameStatisticsFactory.getInstance()), this, METHOD_NAME);
            GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
            gameAdState.getAdvertisements().stopAll();
            if (!(this.isDestroyed()))
            {
                this.stopGameCanvasRunnableInterface();
                this.setGameCanvasRunnableInterface(NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE);
                this.mediaShutdown();
            }
            else
            {
                this.logUtil.putF("Midlet Managment Error: Midlet Should Only Be Destroyed Once", this, METHOD_NAME);
            }
            base.destroyApp(true);
            PreLogUtil.put(this.commonStrings.END, this, METHOD_NAME);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, METHOD_NAME, e);
        }
        this.logUtil.putF(this.commonStrings.END, this, METHOD_NAME);
        }
    

        public override void startApp()
        {
        {
            GameAdState gameAdState = this.gameAdStateFactory.getCurrentInstance();
            gameAdState.getAdvertisements().startAll();
            String START_APP = "startApp";
            this.logUtil.putF(this.commonStrings.START, this, START_APP);
            Object gameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
            if (JR.same(gameCanvasRunnableInterface, NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE))
            {
                this.gameMidletStateFactory.setCurrentGameState(this.gameStateFactory.NO_GAME_STATE);
                this.setDemo();
            }
            else
            {
                this.logUtil.putF("GameCanvasRunnableInterface is available", this, START_APP);
                if (JR.same(gameCanvasRunnableInterface, this.getCurrentDisplayable()))
                {
                    this.unPauseAppBackground(false);
                }
                else
                {
                    this.logUtil.putF("GameCanvasRunnableInterface is not current displayable", this, START_APP);
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "startApp", e);
            this.destroyApp(false);
            this.notifyDestroyed();
        }
        }
    

        public override void commandAction(Command command, Displayable displayable)
        {
        {
            String displayableAsString = this.NO_DISPLAYABLE;
            if (displayable != null)
            {
                displayableAsString = JR.toString(displayable);
            }
            String label = this.NO_COMMAND;
            if (command != null)
            {
                label = command.getLabel();
            }
            PreLogUtil.put(JR.toString(new StringMaker().append_(this.COMMAND_NAME).append_(label).append_(this.DISPLAYABLE).append_(displayableAsString)), this, this.COMMAND_ACTION);
            GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
            GameCanvasRunnableInterface allbinaryGameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
            Object gameCanvasRunnableInterface = allbinaryGameCanvasRunnableInterface;
            if (JR.same(command, gameCommandsFactory.SHOW_GAME_CANVAS))
            {
                if ((!JR.same(this.getDisplay().getCurrent(), gameCanvasRunnableInterface)) && (allbinaryGameCanvasRunnableInterface.getType() != NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE.getType()))
                {
                    this.setDisplay(((Displayable)(Object)(gameCanvasRunnableInterface)));
                }
                this.unPauseAppBackground(false);
            }
            else if (JR.same(command, gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS))
            {
                MenuListener menuListener = ((MenuListener)(Object)(displayable));
                menuListener.close();
                this.setDisplay(((Displayable)(Object)(gameCanvasRunnableInterface)));
                this.unPauseAppBackground(false);
            }
            else if (JR.same(command, gameCommandsFactory.EXIT_COMMAND))
            {
                if (GameMidletEventHandler.getInstance().getEventListenerInterfaceListP().size() == 0)
                {
                    this.exitProgress(true);
                }
                GameMidletEventHandler.getInstance().fireEvent(new DemoGameMidletEvent(this, DemoGameMidletStateFactory.getInstance().NONE));
            }
            else if (JR.same(command, gameCommandsFactory.EXIT_WITHOUT_PROGRESS_COMMAND))
            {
                this.exitProgress(false);
            }
            else if (((JR.same(command, gameCommandsFactory.START_COMMAND)) || (JR.same(command, gameCommandsFactory.RESTART_COMMAND))) || (JR.same(command, gameCommandsFactory.CONTINUE_COMMAND)))
            {
                if ((!JR.same(this.gameMidletStateFactory.getCurrentGameState(), this.gameStateFactory.PLAYING_GAME_STATE)) || (JR.same(command, gameCommandsFactory.RESTART_COMMAND)))
                {
                    if (this.gameStartTimeHelper.isTimeTNT())
                    {
                        if ((JR.same(command, gameCommandsFactory.START_COMMAND)) && this.isDemoLoading())
                        {
                            this.logUtil.putF("Trying to Start Game Before Loading Complete", this, this.midletStrings.COMMAND_ACTION);
                        }
                        else
                        {
                            this.startedBefore = true;
                            this.createGame();
                            this.gameMidletStateFactory.setCurrentGameState(this.gameStateFactory.PLAYING_GAME_STATE);
                        }
                    }
                    else
                    {
                        this.logUtil.putF("Starting Game Too Often", this, this.midletStrings.COMMAND_ACTION);
                    }
                }
                else
                {
                    this.logUtil.putF("Already in playing state", this, this.COMMAND_ACTION);
                }
            }
            else if (JR.same(command, gameCommandsFactory.BUY_COMMAND))
            {
                InApplicationPurchaseFactory inApplicationPurchaseFactory = InApplicationPurchaseFactory.getInstance();
                BasicArrayList list = LockableFeatureFactory.getInstance().getList();
                LockableFeature lockableFeature = ((LockableFeature)(Object)(list.get(0)));
                if ((list.size() > 0) && (!(inApplicationPurchaseFactory.isPurchased(lockableFeature))))
                {
                    inApplicationPurchaseFactory.purchase(lockableFeature);
                }
                else
                {
                    TextNotificationUtil.getInstance().fireSuccess("Already Purchased");
                }
            }
            else if (JR.same(command, gameCommandsFactory.QUIT_COMMAND))
            {
                if (this.gameStartTimeHelper.isTimeTNT())
                {
                    if ((displayable is HighScoreTextBox))
                    {
                        MenuListener menuListener = ((MenuListener)(Object)(displayable));
                        menuListener.close();
                    }
                    this.stopGameCanvasRunnableInterface();
                    this.gameMidletStateFactory.setCurrentGameState(this.gameStateFactory.NO_GAME_STATE);
                    this.setDemo();
                }
            }
            else if (JR.same(command, this.myCommandsFactory.RESUME_COMMAND))
            {
                this.unPauseAppBackground(false);
            }
            else if (JR.same(command, this.myCommandsFactory.PAUSE_COMMAND))
            {
                this.pauseAppBackground(false);
            }
            else if (JR.same(command, this.myCommandsFactory.SET_DISPLAYABLE))
            {
                this.pauseAppBackground(false);
                this.setDisplay(displayable);
            }
            else if (JR.same(command, gameCommandsFactory.SET_MENU_DISPLAYABLE))
            {
                this.pauseAppBackground(false);
                MenuListener menuListener = ((MenuListener)(Object)(displayable));
                menuListener.open();
                this.setDisplay(displayable);
            }
            else if (JR.same(command, gameCommandsFactory.START_TRACE))
            {
                this.debugInterface.start();
                AllBinaryGameCanvas gameCanvas = ((AllBinaryGameCanvas)(Object)(allbinaryGameCanvasRunnableInterface));
                gameCanvas.addCommand(gameCommandsFactory.STOP_TRACE);
                gameCanvas.removeCommand(gameCommandsFactory.START_TRACE);
            }
            else if (JR.same(command, gameCommandsFactory.STOP_TRACE))
            {
                this.pauseAppBackground(false);
                this.debugInterface.stop();
                this.unPauseAppBackground(false);
                AllBinaryGameCanvas gameCanvas = ((AllBinaryGameCanvas)(Object)(allbinaryGameCanvasRunnableInterface));
                gameCanvas.addCommand(gameCommandsFactory.START_TRACE);
                gameCanvas.removeCommand(gameCommandsFactory.STOP_TRACE);
            }
            else if (JR.same(command, gameCommandsFactory.DEFAULT_OPTIONS))
            {
                Displayable tempDisplayable = displayable;
                if ((tempDisplayable is GameOptionsForm))
                {
                    GameFeatureFormUtil.getInstance().setDefault(((CommandForm)(Object)(tempDisplayable)));
                }
            }
            else if (JR.same(command, GameInputMappingInstructionsCanvas.DISPLAY))
            {
                Displayable tempDisplayable = displayable;
                if ((tempDisplayable is GameInputMappingCanvas))
                {
                    GameInputMappingCanvas gameInputMappingCanvas = ((GameInputMappingCanvas)(Object)(tempDisplayable));
                    gameInputMappingCanvas.update();
                }
                this.commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getInputMappingInstructionsCanvas());
            }
            else if (HighScoreCommandsFactory.getInstance().isHighScoreCommand(command))
            {
                Displayable tempDisplayable = displayable;
                if ((tempDisplayable is HighScoresCanvas))
                {
                    HighScoresCanvas highScoresCanvas = ((HighScoresCanvas)(Object)(tempDisplayable));
                    highScoresCanvas.updateCommand(command);
                }
            }
            else if (JR.same(command, HighScoreCommands.getInstance().DISPLAY))
            {
                this.commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.createHighScoresCanvas());
            }
            else if (JR.same(command, GameInputMappingInstructionsCanvas.CLOSE))
            {
                MenuListener menuListener = ((MenuListener)(Object)(displayable));
                menuListener.close();
                this.commandAction(GameInputMappingCanvas.DISPLAY, NullCanvas.NULL_CANVAS);
            }
            else if (JR.same(command, GameInputMappingCanvas.DISPLAY))
            {
                if (J2MEUtil.isHTML())
                {
                    this.pauseAppBackground(false);
                }
                this.commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getInputMappingCanvas());
            }
            else if (JR.same(command, GameInputMappingCanvas.DEFAULT))
            {
                Displayable tempDisplayable = displayable;
                if ((tempDisplayable is GameInputMappingCanvas))
                {
                    GameInputMappingCanvas gameInputMappingCanvas = ((GameInputMappingCanvas)(Object)(tempDisplayable));
                    gameInputMappingCanvas.setDefault();
                }
            }
            else if (JR.same(command, InGameOptionsForm.DISPLAY))
            {
                this.pauseAppBackground(false);
                ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
                progressCanvas.addNormalPortion(50, "In Game Options");
                AllBinaryGameLayerManager layerManager = this.createGameLayerManager();
                InGameOptionsFormFactory inGameOptionsFormFactory = InGameOptionsFormFactory.getInstance();
                inGameOptionsFormFactory.init(this, new InGameFeatures(), "Options In Game", layerManager.getBackgroundBasicColor(), layerManager.getForegroundBasicColor());
                CommandForm inGameOptionsForm = inGameOptionsFormFactory.get();
                inGameOptionsForm.setItemStateListener(allbinaryGameCanvasRunnableInterface);
                this.commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, inGameOptionsForm);
            }
            else if (JR.same(command, InGameOptionsForm.DEFAULT))
            {
                InGameOptionsForm inGameOptionsForm = ((InGameOptionsForm)(Object)(InGameOptionsFormFactory.getInstance().get()));
                GameFeatureFormUtil.getInstance().setDefault(inGameOptionsForm);
            }
            else if (JR.same(command, gameCommandsFactory.DISPLAY_OPTIONS))
            {
                AllBinaryMediaManager.setMuted(true);
                this.stopAll();
                MainFeatureFactory mainFeatureFactory = MainFeatureFactory.getInstance();
                this.isFullScreen = this.features.isFeature(mainFeatureFactory.FULL_SCREEN);
                ResizableListenerHandler.getInstance().fireEvent(true);
                this.setResized(false);
                this.commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getGameOptionsForm());
            }
            else if (JR.same(command, gameCommandsFactory.CLOSE_OPTIONS))
            {
                ResizableListenerHandler.getInstance().fireEvent(false);
                this.commandAction(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS, displayable);
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Close isFullScreen/change: ");
                stringBuffer.appendboolean(this.isFullScreen);
                stringBuffer.appendboolean(this.fullScreenUtil.isScreenChange(this.isFullScreen));
                stringBuffer.append_(" isResized: ");
                stringBuffer.appendboolean(this.isResized());
                PreLogUtil.put(JR.toString(stringBuffer), this, this.COMMAND_ACTION);
                if (this.isResized() || this.fullScreenUtil.isScreenChange(this.isFullScreen))
                {
                    this.updateFullScreen();
                }
                AllBinaryMediaManager.setMuted(false);
            }
            else if (JR.same(command, gameCommandsFactory.DISPLAY_LOAD_FORM))
            {
                this.pauseAppBackground(false);
                KeyValuePersistance keyValuePersistance = GamePersistanceSingleton.getInstance();
                keyValuePersistance.clear();
                keyValuePersistance.loadAll(this.abeClientInformation);
                if (JR.same(this.getLoadGameForm(), CommandForm.getNullCommandForm()))
                {
                    AllBinaryGameLayerManager layerManager = this.createGameLayerManager();
                    this.setLoadGameForm(new LoadGameForm(this, "Load Game", layerManager.getBackgroundBasicColor(), layerManager.getForegroundBasicColor()));
                }
                else
                {
                    this.getLoadGameForm().update();
                }
                this.commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getLoadGameForm());
            }
            else if (JR.same(command, gameCommandsFactory.LOAD_FILE))
            {
                LoadGameForm loadGameForm = ((LoadGameForm)(Object)(this.getLoadGameForm()));
                int32 index = loadGameForm.getSelectedId();
                if (index != (-1))
                {
                    KeyValuePersistance keyValuePersistance = GamePersistanceSingleton.getInstance();
                    this.setStartStateHashtable(keyValuePersistance.get(index));
                    MenuListener menuListener = this.getLoadGameForm();
                    menuListener.close();
                    PreLogUtil.put(JR.toString(BasicMotionGesturesHandler.getInstance()), this, this.COMMAND_ACTION);
                    this.commandAction(gameCommandsFactory.START_COMMAND, NullCanvas.NULL_CANVAS);
                    PreLogUtil.put(JR.toString(BasicMotionGesturesHandler.getInstance()), this, this.COMMAND_ACTION);
                }
            }
            else if (JR.same(command, gameCommandsFactory.DELETE_FILE))
            {
                LoadGameForm loadGameForm = ((LoadGameForm)(Object)(this.getLoadGameForm()));
                int32 index = loadGameForm.getSelectedText();
                if (index != (-1))
                {
                    KeyValuePersistance keyValuePersistance = GamePersistanceSingleton.getInstance();
                    keyValuePersistance.delete_(this.abeClientInformation, index);
                    keyValuePersistance.clear();
                    keyValuePersistance.loadAllSize(this.abeClientInformation, 1);
                    this.getLoadGameForm().update();
                }
            }
            else if (JR.same(command, gameCommandsFactory.SAVE))
            {
                KeyValuePersistance keyValuePersistance = GamePersistanceSingleton.getInstance();
                this.pauseAppBackground(false);
                keyValuePersistance.save(this.abeClientInformation, this.getCurrentStateHashtable());
                this.unPauseAppBackground(false);
            }
            else if (JR.same(command, HighScoreUtil.SUBMIT_TEXTBOX_COMMAND))
            {
                this.logUtil.putF("Submitted Score", this, this.COMMAND_ACTION);
                if ((displayable is HighScoreTextBox))
                {
                    HighScoreTextBox highScoreTextBox = ((HighScoreTextBox)(Object)(displayable));
                    highScoreTextBox.submitted = true;
                }
                allbinaryGameCanvasRunnableInterface.setHighScoreSubmitted(true);
                this.commandAction(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS, displayable);
            }
            else if (JR.same(command, gameCommandsFactory.DISPLAY_ABOUT))
            {
                this.aboutCommandProcessor.process(this, gameCommandsFactory.SET_MENU_DISPLAYABLE, this.getAboutCanvas());
            }
            else if (JR.same(command, gameCommandsFactory.OPEN_WEB_URL))
            {
                this.webCommandProcessor.process(this, gameCommandsFactory.OPEN_WEB_URL, NullCanvas.NULL_CANVAS);
            }
            else if (JR.same(command, gameCommandsFactory.TOGGLE_KEYBOARD))
            {
                VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();
                virtualKeyboardEventHandler.fireEvent(virtualKeyboardEventHandler.SHOW_EVENT);
            }
            else if (this.tsUtil.compareTo(command.getLabel(), gameCommandsFactory.TOGGLE_FULLSCREEN.getLabel()) == 0)
            {
                MainFeatureFactory mainFeatureFactory = MainFeatureFactory.getInstance();
                bool isFullScreen = this.features.isFeature(mainFeatureFactory.FULL_SCREEN);
                if (isFullScreen)
                {
                    this.features.removeDefault(mainFeatureFactory.FULL_SCREEN);
                }
                else
                {
                    this.features.addDefault(mainFeatureFactory.FULL_SCREEN);
                }
                this.updateFullScreen();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(JR.toString(new StringMaker().append_(this.commonStrings.EXCEPTION_LABEL).append_(command.getLabel())), this, this.midletStrings.COMMAND_ACTION, e);
            if (!JR.same(command, GameCommandsFactory.getInstance().EXIT_COMMAND))
            {
                this.exitProgress(false);
            }
        }
        }
    

        public void updateFullScreen()
        {
        MainFeatureFactory mainFeatureFactory = MainFeatureFactory.getInstance();
        bool isFullScreen = this.features.isFeature(mainFeatureFactory.FULL_SCREEN);
        Displayable displayable = this.getDisplay().getCurrent();
        if ((displayable is Canvas))
        {
            Canvas canvas = ((Canvas)(Object)(displayable));
            canvas.setFullScreenMode(isFullScreen);
        }
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual MyCanvas getInputMappingInstructionsCanvas()
        {
        return new GameInputMappingInstructionsCanvas(this, this.createGameLayerManager());
        }
    

        public virtual MyCanvas getInputMappingCanvas()
        {
        return new GameInputMappingCanvas(this.abeClientInformation, this, this.createGameLayerManager(), this.getHelpPaintable());
        }
    

        public virtual MyCanvas getAboutCanvas()
        {
        return new BasicPaintablesCanvas(this, CanvasStrings.getInstance().ABOUT, this.createGameLayerManager(), AboutPaintableFactory.getInstance().paintableArray);
        }
    

        public virtual HelpPaintable getHelpPaintable()
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    

        public virtual HighScoresCanvas createHighScoresCanvas()
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    

        public virtual void startGameCanvasRunnableInterface()
        {
        ThreadFactoryUtil threadFactoryUtil = ThreadFactoryUtil.getInstance();
        this.thread = threadFactoryUtil.getInstanceGameCanvasRunnable(this.allbinaryGameCanvasRunnableInterface);
        this.logUtil.putF(JR.toString(new StringMaker().append_("Thread Priority: ").appendint(this.thread.getPriority())), this, "startGameCanvasRunnableInterface");
        this.allbinaryGameCanvasRunnableInterface.setThread(this.thread);
        threadFactoryUtil.start(this.thread);
        }
    

        public virtual void stopGameCanvasRunnableInterface()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
        GameNotificationEventHandler.getInstance().removeAllListeners();
        ColorChangeEventHandler.getInstance().removeAllListeners();
        GameEventHandlerUtil.removeAllListeners();
        GameCanvasRunnableInterface gameCanvasRunnableInterface = this.allbinaryGameCanvasRunnableInterface;
        if (!JR.same(gameCanvasRunnableInterface, NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE))
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_("Set Running False: ").append_(JR.toString(gameCanvasRunnableInterface))), this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
            gameCanvasRunnableInterface.setRunning(false);
        }
        else
        {
            this.logUtil.putF("StopGame - Could Not Stop", this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
        }
        ThreadUtil.getInstance().join(this.thread);
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        if (this.features.isFeature(MainFeatureFactory.getInstance().LOAD_ALL))
        {
            progressCanvas.addNormalPortion(50, "Stopped Game Runnable");
        }
        else
        {
            progressCanvas.addNormalPortion(50, "Stopped Main Runnable");
        }
        this.logUtil.putF(this.commonStrings.END, this, this.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE);
        }
    

        public virtual GameCanvasRunnableInterface getGameCanvasRunnableInterface()
        {
        return this.allbinaryGameCanvasRunnableInterface;
        }
    

        public virtual void setGameCanvasRunnableInterface(GameCanvasRunnableInterface gameCanvasRunnableInterface)
        {
        this.allbinaryGameCanvasRunnableInterface = gameCanvasRunnableInterface;
        }
    

        public virtual AllBinaryGameLayerManager createGameLayerManager()
        {
        GameInfo gameInfo = new GameInfo(GameTypeFactory.getInstance().SINGLE_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, 1, 1);
        return new AllBinaryGameLayerManager(this.basicColorFactory.BLACK, this.basicColorFactory.WHITE, gameInfo);
        }
    

        public virtual CommandForm getGameOptionsForm()
        {
        AllBinaryGameLayerManager layerManager = this.createGameLayerManager();
        return GameOptionsFormFactory.getInstance().init(this, "Game Options", layerManager.getBackgroundBasicColor(), layerManager.getForegroundBasicColor());
        }
    

        public virtual void save()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.SAVE);
        ABHashtable hashtable = this.getCurrentStateHashtable();
        GamePersistanceSingleton.getInstance().save(this.abeClientInformation, hashtable);
        }
    

        public override ABHashtable getCurrentStateHashtable()
        {
        this.logUtil.putF(this.commonStrings.START, this, "getCurrentStateHashtable");
        ABHashtable hashtable = StdUtil.getInstance().createHashtable();
        if (!JR.same(this.allbinaryGameCanvasRunnableInterface, NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE))
        {
            ABHashtable currentHashtable = this.allbinaryGameCanvasRunnableInterface.getCurrentStateHashtable();
            Enumeration enumeration = currentHashtable.keys();
            Object key = null;
            while (this.enumerationUtil.hasMoreElements(enumeration))
            {
                key = this.enumerationUtil.nextElement(enumeration);
                hashtable.put(key, currentHashtable.get(key));
            }
        }
        return hashtable;
        }
    

        public virtual void setLoadGameForm(LoadGameForm loadGameForm)
        {
        this.loadGameForm = loadGameForm;
        }
    

        public virtual CommandForm getLoadGameForm()
        {
        return this.loadGameForm;
        }
    

        public virtual void setResized(bool resized)
        {
        this.resized = resized;
        }
    

        public virtual bool isResized()
        {
        return this.resized;
        }
    

        public virtual bool isDemoLoading()
        {
        if (this.startedBefore)
        {
            return false;
        }
        Displayable displayable = this.getDisplay().getCurrent();
        if ((displayable is DemoCanvas))
        {
            DemoCanvas demoCanvas = ((DemoCanvas)(Object)(displayable));
            if (demoCanvas.isDemoLoading())
            {
                return true;
            }
        }
        return false;
        }
    }
}

