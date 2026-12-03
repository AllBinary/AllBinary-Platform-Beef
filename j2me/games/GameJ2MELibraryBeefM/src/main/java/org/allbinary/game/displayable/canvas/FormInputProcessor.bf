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

    public class FormInputProcessor : InputProcessor
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public GameKeyEventFactory gameKeyEventFactory;
        public DownKeyEventHandler downKeyEventHandler;
        public UpGameKeyEventHandler upGameKeyEventHandler;
        public InputFactory inputFactory;
        public PlatformKeyFactory platformKeyFactory;
        public AllBinaryGameCanvas allBinaryGameCanvas;

        public void jfields_FormInputProcessor()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.gameKeyEventFactory = GameKeyEventFactory.getInstance();
            this.downKeyEventHandler = DownKeyEventHandler.getInstance();
            this.upGameKeyEventHandler = UpGameKeyEventHandler.getInstance();
            this.inputFactory = InputFactory.getInstance();
            this.platformKeyFactory = PlatformKeyFactory.getInstance();
        }
    

        public this(AllBinaryGameCanvas allBinaryGameCanvas)
        {
            this.jfields_FormInputProcessor();
        this.allBinaryGameCanvas = allBinaryGameCanvas;
        }
    

        public override void keyPressedByDevice(int32 keyCode, int32 deviceId)
        {
        {
            PreLogUtil.put(JR.toString(new StringMaker().append_(this.inputFactory.KEY_CODE_LABEL).appendint(keyCode).append_(CommonSeps.getInstance().SPACE).append_(this.inputFactory.DEVICE_ID_LABEL).appendint(deviceId)), this, this.gameInputStrings.KEY_PRESSED);
            Input input = this.inputFactory.getInstanceById(keyCode);
            GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this.allBinaryGameCanvas, input);
            this.downKeyEventHandler.fireEventForGameKeyEvent(gameKeyEvent);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ADD_KEY_EVENT, e);
        }
        }
    

        public override void keyReleasedByDevice(Canvas canvas, int32 keyCode, int32 deviceId)
        {
        {
            Input input = this.inputFactory.getInstanceById(keyCode);
            if (this.platformKeyFactory.isEnter(input))
            {
                PreLogUtil.put(JR.toString(new StringMaker().append_(this.inputFactory.KEY_CODE_LABEL).appendint(keyCode).append_(CommonSeps.getInstance().SPACE).append_(this.inputFactory.DEVICE_ID_LABEL).appendint(deviceId)), this, this.gameInputStrings.KEY_RELEASED);
                GameKey gameKey = GameKeyFactory.getInstance().KEY_NUM0;
                GameKeyEventSourceInterface gameKeyEventSourceInterface = ((GameKeyEventSourceInterface)(Object)(canvas));
                GameKeyEvent gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(gameKeyEventSourceInterface, gameKey);
                this.upGameKeyEventHandler.fireEvent(gameKeyEvent);
                this.upGameKeyEventHandler.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ADD_KEY_EVENT, e);
        }
        }
    }
}

