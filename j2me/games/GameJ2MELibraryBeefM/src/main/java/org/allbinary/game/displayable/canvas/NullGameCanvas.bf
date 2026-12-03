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

    public class NullGameCanvas : AllBinaryGameCanvas
    {
        public bool runningNull;
        public static Object instance;
        public const String NO_GAME = "No Background Game";
        public const int32 TYPE = 1;

        static this()
        {
            NullGameCanvas.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_NullGameCanvas()
        {
            this.runningNull = true;
        }
    

        public static NullGameCanvas createNull()
        {
        {
            return new NullGameCanvas(AllBinaryGameLayerManager.getNullInstance());
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            LogUtil.getInstance().put(CommonStrings.getInstance().EXCEPTION, "NullGameCanvas", CommonStrings.getInstance().GET_INSTANCE, e);
            { JR.Throw(new JRuntimeException()); return default; }
        }
        }
    

        public static NullGameCanvas getInstance()
        {
        if (JR.same(NullGameCanvas.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            NullGameCanvas.instance = NullGameCanvas.createNull();
        }
        return ((NullGameCanvas)(Object)(NullGameCanvas.instance));
        }
    

        public static NullGameCanvas createCanvas(AllBinaryGameLayerManager gameLayerManager)
        {
        NullGameCanvas nullGameCanvas = new NullGameCanvas(gameLayerManager);
        nullGameCanvas.setInitialized(true);
        nullGameCanvas.setTitle(NullGameCanvas.NO_GAME);
        return nullGameCanvas;
        }
    

        public this(AllBinaryGameLayerManager gameLayerManager) : base(NullCommandListener.NULL_COMMAND_LISTENER, gameLayerManager, NoHighScoresFactory.getInstance(), BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY, false)
        {
            this.jfields_NullGameCanvas();
        
        base.setWait(1200);
        }
    

        public override bool isGameOver()
        {
        return false;
        }
    

        public override void setRunning(bool running)
        {
        this.runningNull = running;
        }
    

        public override bool isRunning()
        {
        return this.runningNull;
        }
    

        public override void pause()
        {
        this.setPaused(true);
        }
    

        public override void unPause()
        {
        this.setPaused(false);
        }
    

        public override void initCommands(CommandListener cmdListener)
        {
        this.removeAllCommands();
        this.setCommandListener(cmdListener);
        }
    

        public override void buildGameInit(bool isProgress)
        {
        }
    

        public override void draw(Graphics graphics)
        {
        }
    

        public override void run()
        {
        {
            this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
        }
    

        public override int32 getType()
        {
        return NullGameCanvas.TYPE;
        }
    }
}

