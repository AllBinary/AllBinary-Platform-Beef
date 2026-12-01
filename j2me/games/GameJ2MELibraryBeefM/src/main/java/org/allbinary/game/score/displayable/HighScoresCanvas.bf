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

    public class HighScoresCanvas : GameCommandCanvas, HighScoresResultsListener
    {
        public Paintable paintable;
        public HighScoreCommandsFactory highScoreCommandsFactory;
        public SimpleTextPaintable waitPaintable;
        public HighScoresPaintable highScoresPaintable;
        public HighScoresFactoryInterface highScoresFactoryInterface;
        public ColorFillBasePaintable colorFillPaintable;
        public HighScoresHelperBase highScoresHelper;
        public GameInfo gameInfo;
        public HighScoresCanvasInputProcessor highScoresCanvasInputProcessor;
        public Command currentCommand;
        public bool hasPainted;
        public const String NAME = "HighScoresCanvas";

        public void jfields_HighScoresCanvas()
        {
            this.paintable = NullPaintable.getInstance();
            this.highScoreCommandsFactory = HighScoreCommandsFactory.getInstance();
            this.waitPaintable = new SimpleTextPaintable(this.commonStrings.PLEASE_WAIT_FOR_SERVER, BasicColorFactory.getInstance().WHITE);
            this.highScoresHelper = new HighScoresHelperBase();
            this.currentCommand = this.highScoreCommandsFactory.HIGH_SCORE_COMMANDS[0];
            this.hasPainted = false;
        }
    

        public this(CommandListener commandListener, AllBinaryGameLayerManager allBinaryGameLayerManager, GameInfo gameInfo, HighScoresPaintable paintable, HighScoresFactoryInterface highScoresFactoryInterface, HighScoresCanvasInputProcessorFactoryInterface highScoresCanvasInputProcessorFactoryInterface) : base(commandListener, HighScoresCanvas.NAME, allBinaryGameLayerManager.getBackgroundBasicColor(), allBinaryGameLayerManager.getForegroundBasicColor())
        {
            this.jfields_HighScoresCanvas();
        
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.highScoresPaintable = paintable;
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.highScoresCanvasInputProcessor = highScoresCanvasInputProcessorFactoryInterface.getInstance(this);
        this.gameInfo = gameInfo;
        this.waitPaintable.setBasicColorP(allBinaryGameLayerManager.getForegroundBasicColor());
        this.getHighScoresPaintable().setBasicColorP(allBinaryGameLayerManager.getForegroundBasicColor());
        this.colorFillPaintable = ColorFillPaintableFactory.getInstance().getInstance(allBinaryGameLayerManager.getBackgroundBasicColor(), false);
        if (((int32)this.highScoresHelper.getHighScoresArray().Count) == ((int32)NoHighScoresFactory.getInstance().NO_HIGH_SCORES.Count))
        {
            this.setPaintable(this.waitPaintable);
        }
        else
        {
            this.logUtil.putF("Show HighScores that are already loaded", this, this.commonStrings.CONSTRUCTOR);
            this.updateCommand(this.currentCommand);
            this.setPaintable(this.getHighScoresPaintable());
        }
        SecondaryThreadPool.getInstance().runTask(new HighScoreRunnable(this));
        }
    

        public override void initCommands(CommandListener cmdListener)
        {
        this.removeAllCommands();
        this.addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS);
        this.setCommandListener(cmdListener);
        }
    

        public override void open()
        {
        base.open();
        this.highScoresCanvasInputProcessor.open();
        }
    

        public override void close()
        {
        base.close();
        this.highScoresCanvasInputProcessor.close();
        }
    

        public override void paint(Graphics graphics)
        {
        this.colorFillPaintable.paint(graphics);
        this.paintable.paint(graphics);
        if (!JR.same(this.waitPaintable, this.paintable))
        {
            this.highScoresCanvasInputProcessor.paint(graphics);
        }
        base.paint(graphics);
        this.hasPainted = true;
        }
    

        public virtual void executeUpdate()
        {
        {
            this.highScoresFactoryInterface.fetchHighScores(this.getGameInfo(), this);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
        }
        }
    

        public HighScoresPaintable getHighScoresPaintable()
        {
        return this.highScoresPaintable;
        }
    

        public virtual void setHighScoresArray(HighScores[] highScoresArray)
        {
        {
            if (highScoresArray != null)
            {
                this.logUtil.putF(JR.toString(new StringMaker().append_(this.commonStrings.START).appendint(((int32)highScoresArray.Count))), this, "setHighScoresArray");
            }
            else
            {
                this.logUtil.putF(this.commonStrings.START, this, "setHighScoresArray");
            }
            this.highScoresHelper.setHighScoresArray(highScoresArray);
            this.updateCommand(this.currentCommand);
            this.setPaintable(this.getHighScoresPaintable());
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
        }
        }
    

        public virtual void updateCommand(Command command)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(this.commonStrings.START).append_(this.stringUtil.toString(command))), this, this.commonStrings.UPDATE);
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        if (this.highScoreCommandsFactory.isHighScoreCommand(command))
        {
            int32 index = this.highScoreCommandsFactory.getIndex(command);
            int32 nextIndex = index + 1;
            HighScores[] highScoresArray = this.highScoresHelper.getHighScoresArray();
            if (nextIndex >= ((int32)highScoresArray.Count))
            {
                nextIndex = 0;
            }
            if (((int32)highScoresArray.Count) > 0)
            {
                this.getHighScoresPaintable().setHighScores(highScoresArray[index]);
            }
            else
            {
                this.getHighScoresPaintable().setHighScores(NullHighScoresSingletonFactory.getInstance());
            }
            if (index != nextIndex)
            {
                this.removeAllCommands();
                this.addCommand(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
                this.addCommand(this.highScoreCommandsFactory.HIGH_SCORE_COMMANDS[nextIndex]);
            }
        }
        this.currentCommand = command;
        this.close();
        base.initMenu();
        this.open();
        this.repaintBehavior.onChangeRepaint(this);
        }
    

        public virtual GameInfo getGameInfo()
        {
        return this.gameInfo;
        }
    

        public void setPaintable(Paintable paintable)
        {
        this.paintable = paintable;
        this.repaintBehavior.onChangeRepaint(this);
        }
    }
}

