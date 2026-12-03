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

    public class GameCanvasInputProcessor : InputProcessor
    {
        public LogUtil logUtil;
        public AllBinaryGameCanvas allBinaryGameCanvas;
        public DownGameKeyEventHandler downGameKeyEventHandler;
        public UpGameKeyEventHandler upGameKeyEventHandler;
        public DownKeyEventHandler downKeyEventHandler;
        public SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        public InputToGameKeyMapping inputToGameKeyMapping;
        public GameKey NONE;
        public GameKeyEventFactory gameKeyEventFactory;

        public void jfields_GameCanvasInputProcessor()
        {
            this.logUtil = LogUtil.getInstance();
            this.downGameKeyEventHandler = DownGameKeyEventHandler.getInstance();
            this.upGameKeyEventHandler = UpGameKeyEventHandler.getInstance();
            this.downKeyEventHandler = DownKeyEventHandler.getInstance();
            this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
            this.inputToGameKeyMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping();
            this.NONE = GameKeyFactory.getInstance().NONE;
            this.gameKeyEventFactory = GameKeyEventFactory.getInstance();
        }
    

        public this(AllBinaryGameCanvas allBinaryGameCanvas)
        {
            this.jfields_GameCanvasInputProcessor();
        this.allBinaryGameCanvas = allBinaryGameCanvas;
        this.inputToGameKeyMapping.init(this.allBinaryGameCanvas);
        }
    

        public override void keyPressedByDevice(int32 keyCode, int32 deviceId)
        {
        {
            GameKey gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this.allBinaryGameCanvas, keyCode);
            if (!JR.same(gameKey, this.NONE))
            {
                GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this.allBinaryGameCanvas, gameKey);
                this.downGameKeyEventHandler.fireEvent(gameKeyEvent);
                this.downGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent);
            }
            else
            {
                this.logUtil.putF(JR.toString(new StringMaker().append_(this.gameInputStrings.NO_KEY).appendint(keyCode)), this, this.gameInputStrings.ADD_KEY_EVENT);
            }
            Object keyCodeAsInteger = this.smallIntegerSingletonFactory.getAtNoThrow(keyCode);
            this.downKeyEventHandler.fireEventI(keyCodeAsInteger);
            this.downKeyEventHandler.getInstanceForDevice(deviceId).fireEventI(keyCodeAsInteger);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e);
        }
        }
    

        public override void keyReleasedByDevice(Canvas canvas, int32 keyCode, int32 deviceId)
        {
        this.removeGameKeyEvent(canvas, keyCode, deviceId, false);
        }
    

        public void removeGameKeyEvent(Canvas canvas, int32 keyCode, int32 deviceId, bool repeated)
        {
        {
            GameKey gameKey = this.inputToGameKeyMapping.getInstanceForCanvas(canvas, keyCode);
            if (!JR.same(gameKey, this.NONE))
            {
                GameKeyEventSourceInterface gameKeyEventSourceInterface = ((GameKeyEventSourceInterface)(Object)(canvas));
                GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(gameKeyEventSourceInterface, gameKey);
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
    }
}

