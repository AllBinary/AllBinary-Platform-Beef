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

    public class ProgressCanvas : RunnableCanvas, PaintableInterface, UpdateMyFontInterface
    {
        public bool hasPainted;
        public BasicColor backgroundBasicColor;
        public Paintable GAUGE_PAINTABLE;
        public float maxValue;
        public ABCustomGaugeItem gauge;
        public String TEXT;
        public MyFontProcessor updateMyFontProcessor;
        public MyFontProcessor myFontProcessor;
        public AllBinaryMidlet allbinaryMidlet;
        public float value;
        public String text;
        public bool background;
        public PaintableInterface paintable;
        public bool inProgress;
        public Processor IN_GAME_PROCESSOR;
        public Processor inGameProcessor;
        public ProgressEndListener progressEndListener;
        public String backgroundLabel;
        public String START_BACKGROUND;
        public String ADD_PORTION;
        public String ADD_EARLY_PORTION;

        public void jfields_ProgressCanvas()
        {
            this.GAUGE_PAINTABLE = new ProgressPaintable(this);
            this.maxValue = 100.0f;
            this.TEXT = this.commonStrings.LOADING;
            this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
            this.myFontProcessor = this.updateMyFontProcessor;
            this.allbinaryMidlet = AllBinaryMidlet.getNullInstance();
            this.text = this.TEXT;
            this.background = true;
            this.paintable = this.GAUGE_PAINTABLE;
            this.inProgress = false;
            this.IN_GAME_PROCESSOR = new ProgressCanvas_jAnon1(this);
            this.inGameProcessor = Processor.getInstance();
            this.progressEndListener = ProgressEndListener.instance;
            this.backgroundLabel = "Background AI Game Loading...";
            this.START_BACKGROUND = "startBackground";
            this.ADD_PORTION = "addPortion";
            this.ADD_EARLY_PORTION = "addEarlyPortion";
        }
    

        public this(String title, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(NullCommandListener.NULL_COMMAND_LISTENER, CanvasStrings.getInstance().EMPTY_CHILD_NAME_LIST, false)
        {
            this.jfields_ProgressCanvas();
        
        this.backgroundBasicColor = backgroundBasicColor;
        this.gauge = new ABCustomGaugeItem(StringUtil.getInstance().EMPTY_STRING, JR.d2i(this.maxValue), 0, backgroundBasicColor, foregroundBasicColor);
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.gauge.setHeight(font.getHeight() + 2);
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public virtual void init(AllBinaryMidlet gameMidlet)
        {
        this.allbinaryMidlet = gameMidlet;
        }
    

        public virtual void update(Graphics graphics)
        {
        }
    

        public override void initCommands(CommandListener cmdListener)
        {
        }
    

        public float getMaxValue()
        {
        return this.maxValue;
        }
    

        public virtual void start()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START_METHOD_NAME);
        this.setBackground(true);
        this.gauge.setHeight(30);
        this.gauge.setLabel(this.commonStrings.PLEASE_WAIT);
        this.setText(this.TEXT);
        this.setValue(0);
        this.inGameProcessor = Processor.getInstance();
        this.paintable = this.GAUGE_PAINTABLE;
        this.inProgress = true;
        }
    

        public virtual void startBackground(bool background)
        {
        this.logUtil.putF(this.commonStrings.START, this, this.START_BACKGROUND);
        this.setBackground(background);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.gauge.setLabel(this.backgroundLabel);
        this.setText(this.TEXT);
        this.setValue(0);
        this.inGameProcessor = Processor.getInstance();
        this.paintable = this.GAUGE_PAINTABLE;
        }
    

        public virtual void endActual()
        {
        this.allbinaryMidlet.commandAction(GameCommandsFactory.getInstance().SHOW_GAME_CANVAS, NullCanvas.NULL_CANVAS);
        this.inProgress = false;
        this.inGame();
        }
    

        public virtual void inGame()
        {
        this.progressEndListener.onEndEvent();
        this.inGameProcessor = this.IN_GAME_PROCESSOR;
        }
    

        public virtual void end()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME);
        this.gauge.setValue(this.getMaxValue());
        this.endActual();
        this.paintable = NullPaintable.getInstance();
        }
    

        public virtual void endFromInitialLazyLoadingComplete()
        {
        this.progressEndListener.onEndEvent();
        this.gauge.setValue(this.getMaxValue());
        this.inGameProcessor = this.IN_GAME_PROCESSOR;
        }
    

        public virtual bool isInGame()
        {
        if (JR.same(this.inGameProcessor, this.IN_GAME_PROCESSOR))
        {
            return true;
        }
        return false;
        }
    

        public virtual void endIfPaintedSinceStart()
        {
        }
    

        public virtual void addEarlyPortion(int32 value, String text, int32 index)
        {
        this.setText(JR.toString(new StringMaker().append_(text).append_(JR.toString(SmallIntegerSingletonFactory.getInstance().getAt(index)))));
        this.gauge.setValue(this.gauge.getValue() + (this.getMaxValue() / value));
        }
    

        public virtual void addPortion(int32 value, String text, int32 index)
        {
        this.setText(JR.toString(new StringMaker().append_(text).append_(JR.toString(SmallIntegerSingletonFactory.getInstance().getAt(index)))));
        PreLogUtil.put(this.text, this, this.ADD_PORTION);
        this.gauge.setValue(this.gauge.getValue() + (this.getMaxValue() / value));
        }
    

        public virtual void addNormalPortion(int32 value, String text)
        {
        if (!JR.sameString(this.text, text))
        {
            PreLogUtil.put(text, this, this.ADD_PORTION);
        }
        this.setText(text);
        this.gauge.setValue(this.gauge.getValue() + (this.getMaxValue() / value));
        }
    

        public virtual void setValue(int32 value)
        {
        this.value = ((float)(value));
        this.gauge.setValue(((float)(value)));
        }
    

        public override void paint(Graphics graphics)
        {
        this.paintable.paint(graphics);
        }
    

        public virtual void paint2(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        graphics.setColor(this.backgroundBasicColor.intValue());
        graphics.fillRect(0, 0, this.displayInfo.getLastWidth(), this.displayInfo.getLastHeight());
        this.gauge.paintXY(graphics, 0, 0);
        this.hasPainted = true;
        }
    

        public override void paintThreed(Graphics graphics)
        {
        }
    

        public virtual float getValue()
        {
        return this.value;
        }
    

        public virtual void setText(String text)
        {
        this.text = text;
        }
    

        public virtual String getText()
        {
        return this.text;
        }
    

        public virtual void setBackground(bool background)
        {
        this.background = background;
        }
    

        public virtual bool isBackground()
        {
        return this.background;
        }
    }

    public class ProgressCanvas_jAnon1 : Processor
    {
        public ProgressCanvas jouter;
        public ThreadPool pathFindingThreadPool;

        public this(ProgressCanvas jouter) : base()
        {
            this.jouter = jouter;
            this.pathFindingThreadPool = PathFindingThreadPool.getInstance();
        }

        public override void process()
        {
            this.pathFindingThreadPool.runAPriorityTask();
        }
    }
}

