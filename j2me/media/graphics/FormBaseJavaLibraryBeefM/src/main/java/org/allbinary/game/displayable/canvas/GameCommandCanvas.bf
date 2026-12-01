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

    public class GameCommandCanvas : MyCanvas, MenuListener, DisplayChangeEventListener, UpdateMyFontInterface
    {
        public Processor repaintProcessor;
        public GameInputStrings gameInputStrings;
        public BasicColor foregroundBasicColor;
        public BasicColor backgroundBasicColor;
        public InputToGameKeyMapping inputToGameKeyMapping;
        public GameKeyFactory gameKeyFactory;
        public GameKeyEventFactory gameKeyEventFactory;
        public DownGameKeyEventHandler downGameKeyEventHandler;
        public UpGameKeyEventHandler upGameKeyEventHandler;
        public RepaintBehavior repaintBehavior;
        public MyFontProcessor updateMyFontProcessor;
        public MyFontProcessor myFontProcessor;
        public int32 foregroundColor;
        public int32 backgroundColor;
        public BasicMenuInputProcessor menuInputProcessor;
        public Paintable menuPaintable;
        public PaintableForm menuForm;
        public bool isSingleKeyRepeatableProcessing;
        public int32 fontHeight;
        public const int32 id = 0;

        public void jfields_GameCommandCanvas()
        {
            this.repaintProcessor = ScreenRepaintProcessorFactory.getInstance().create(this);
            this.gameInputStrings = GameInputStrings.getInstance();
            this.inputToGameKeyMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping();
            this.gameKeyFactory = GameKeyFactory.getInstance();
            this.gameKeyEventFactory = GameKeyEventFactory.getInstance();
            this.downGameKeyEventHandler = DownGameKeyEventHandler.getInstance();
            this.upGameKeyEventHandler = UpGameKeyEventHandler.getInstance();
            this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
            this.myFontProcessor = this.updateMyFontProcessor;
            this.menuInputProcessor = NoMenuInputProcessor.getInstance();
            this.menuPaintable = NullPaintable.getInstance();
            this.menuForm = PaintableForm.getNullPaintableForm();
            this.isSingleKeyRepeatableProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS);
            this.fontHeight = 0;
        }
    

        public this(CommandListener cmdListener, String name, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(name, CanvasStrings.getInstance().EMPTY_CHILD_NAME_LIST)
        {
            this.jfields_GameCommandCanvas();
        
        this.repaintBehavior = RepaintBehavior.getInstance();
        this.foregroundBasicColor = foregroundBasicColor;
        this.backgroundBasicColor = backgroundBasicColor;
        this.foregroundColor = this.foregroundBasicColor.intValue();
        this.backgroundColor = this.backgroundBasicColor.intValue();
        this.initCommands(cmdListener);
        if (!JR.same(cmdListener, NullCommandListener.NULL_COMMAND_LISTENER))
        {
            {
                this.initMenu();
                this.repaintProcessor.process();
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                { JR.Throw(new JRuntimeException()); return; }
            }
        }
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        {
            Font font = graphics.getFont();
            this.logUtil.putF(JR.toString(new StringMaker().append_(this.commonStrings.START).append_(this.canvasStrings.FD_WIDTH).appendint(MyFontProcessor.defaultCharWidth(font)).append_(this.canvasStrings.FD_HEIGHT).appendint(font.getHeight())), this, this.canvasStrings.UPDATE_MEASUREMENT);
            this.fontHeight = font.getHeight();
            Rectangle rectangle = this.createRectangle(this.menuForm.size());
            this.menuForm.init(rectangle, FormTypeFactory.getInstance().VERTICAL_CENTER_FORM);
            this.update();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
        }
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(this.commonStrings.START).append_(JR.toString(DisplayInfoSingleton.getInstance()))), this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT);
        this.myFontProcessor = this.updateMyFontProcessor;
        }
    

        public virtual void initCommands(CommandListener cmdListener)
        {
        this.removeAllCommands();
        this.addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener(cmdListener);
        }
    

        public virtual void initMenu()
        {
        ScrollSelectionForm form = this.createForm();
        this.menuForm = form;
        if (!JR.same(form, ScrollSelectionFormNoneFactory.getInstance()))
        {
            this.setMenuInputProcessor(new ImmediateCommandFormInputProcessor(new BasicArrayListD(), -1, this, form));
            this.menuPaintable = new FormPaintable(form);
        }
        this.repaintBehavior.onChangeRepaint(this);
        }
    

        public virtual ScrollSelectionForm createForm()
        {
        ABCustomItem[] items = new CommandTextItemArrayFactory(new AllCommandsVisitor()).getInstance(this.getCommandStack(), this.backgroundBasicColor, this.foregroundBasicColor);
        Rectangle rectangle = this.createRectangle(((int32)items.Count));
        return CommandCurrentSelectionFormFactory.getInstance(StringUtil.getInstance().EMPTY_STRING, items, rectangle, FormTypeFactory.getInstance().VERTICAL_CENTER_FORM, 15, false, this.backgroundBasicColor, this.foregroundBasicColor);
        }
    

        public virtual Rectangle createRectangle(int32 size)
        {
        int32 height = size * this.fontHeight;
        int32 startY = ((this.displayInfo.getLastHeight() * 2) / 3) - height;
        PointFactory pointFactory = PointFactory.getInstance();
        Rectangle rectangle = new Rectangle(pointFactory.createXY(30, startY), this.displayInfo.getLastWidth() - 30, startY);
        return rectangle;
        }
    

        public virtual void open()
        {
        this.logUtil.putF(this.commonStrings.START, this, "open");
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.getMenuInputProcessor());
        GameKeyEventHandler.getInstance().addListener(this.getMenuInputProcessor());
        DisplayChangeEventHandler.getInstance().addListenerInterface(this);
        }
    

        public virtual void close()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CLOSE);
        BasicMotionGesturesHandler.getInstance().removeListener(this.getMenuInputProcessor());
        GameKeyEventHandler.getInstance().removeListener(this.getMenuInputProcessor());
        DisplayChangeEventHandler.getInstance().removeListener(this);
        }
    

        public virtual void update()
        {
        this.repaintProcessor.process();
        }
    

        public virtual int32 getSourceId()
        {
        return GameCommandCanvas.id;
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
        this.logUtil.putF(JR.toString(new StringMaker().append_(CommonSeps.getInstance().SPACE).appendint(keyCode)), this, this.gameInputStrings.KEY_PRESSED);
        this.addGameKeyEvent(keyCode, 0, false);
        }
    

        public override void keyReleasedByDevice(int32 keyCode, int32 deviceId)
        {
        this.removeGameKeyEvent(keyCode, deviceId, false);
        }
    

        public override void keyRepeatedByDevice(int32 keyCode, int32 deviceId)
        {
        if (this.isSingleKeyRepeatableProcessing)
        {
            this.addGameKeyEvent(keyCode, deviceId, true);
        }
        }
    

        public void addGameKeyEvent(int32 keyCode, int32 deviceId, bool repeated)
        {
        {
            GameKey gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            if (!JR.same(gameKey, this.gameKeyFactory.NONE))
            {
                GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
                this.downGameKeyEventHandler.fireEvent(gameKeyEvent);
                this.downGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent);
            }
            else
            {
                this.logUtil.putF(JR.toString(new StringMaker().append_(this.gameInputStrings.NO_KEY).appendint(keyCode)), this, this.gameInputStrings.ADD_KEY_EVENT);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e);
        }
        }
    

        public void removeGameKeyEvent(int32 keyCode, int32 deviceId, bool repeated)
        {
        {
            GameKey gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            if (!JR.same(gameKey, this.gameKeyFactory.NONE))
            {
                GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
                this.upGameKeyEventHandler.fireEvent(gameKeyEvent);
                this.upGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent);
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
    

        public override void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        this.menuPaintable.paint(graphics);
        this.repaintBehavior.repaint(this);
        }
    

        public void setMenuInputProcessor(BasicMenuInputProcessor menuInputProcessor)
        {
        this.menuInputProcessor = menuInputProcessor;
        }
    

        public virtual BasicMenuInputProcessor getMenuInputProcessor()
        {
        return this.menuInputProcessor;
        }
    }
}

