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

    public class PlayerGameNotificationHud : GameNotificationHud, UpdateMyFontInterface
    {
        public GameTickTimeDelayHelper gameTickTimeDelayHelper;
        public String EMPTY_STRING;
        public DisplayInfoSingleton displayInfo;
        public TimeDelayHelper timeDelayHelper;
        public CircularIndexUtil circularIndexUtil;
        public GameNotification gameNotification;
        public GameNotification permanentGameNotification;
        public Processor setAndRemoveProcessor;
        public Processor nextUnremoveableProcessor;
        public Processor processor;
        public String PERMANENT_GAME_NOTIFICATION;
        public String lastString;
        public String string_;
        public CustomGPoint point;
        public int32 width;

        public void jfields_PlayerGameNotificationHud()
        {
            this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
            this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
            this.displayInfo = DisplayInfoSingleton.getInstance();
            this.timeDelayHelper = new TimeDelayHelper(0);
            this.gameNotification = new GameNotification();
            this.permanentGameNotification = new GameNotification();
            this.setAndRemoveProcessor = new SetAndRemoveProcessor(this);
            this.nextUnremoveableProcessor = new NextUnremoveableProcessor(this);
            this.processor = Processor.getInstance();
            this.PERMANENT_GAME_NOTIFICATION = "Permanent Game Notification: ";
            this.lastString = StringUtil.getInstance().EMPTY_STRING;
            this.string_ = this.EMPTY_STRING;
            this.point = CustomGPoint.NULL_CUSTOM_POINT;
        }
    

        public this(int32 location, int32 direction, int32 bufferZone, BasicColor basicColor) : base(location, direction, bufferZone, basicColor)
        {
            this.jfields_PlayerGameNotificationHud();
        
        this.circularIndexUtil = CircularIndexUtil.createInstance(0);
        GameNotificationEventHandler gameNotificationEventHandler = GameNotificationEventHandler.getInstance();
        gameNotificationEventHandler.removeAllListeners();
        gameNotificationEventHandler.addListenerInterface(this);
        }
    

        public override void updateMeasurement(Graphics graphics)
        {
        {
            base.updateMeasurement(graphics);
            Font font = graphics.getFont();
            this.width = font.stringWidth(this.string_);
            this.processor.process();
            this.processor = Processor.getInstance();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
        }
        }
    

        public override GPoint getPoint(int32 x, int32 y)
        {
        this.point = CustomGPoint.getInstance3(0, 0);
        this.point.setX(x);
        this.point.setY(y);
        return this.point;
        }
    

        public override void add(String string_, Object seconds, BasicColor basicColor, Object permanent)
        {
        if (JR.booleanValue(permanent))
        {
            if (!JR.sameString(this.lastString, string_))
            {
                this.lastString = string_;
                this.logUtil.putF(JR.toString(new StringMaker().append_(this.PERMANENT_GAME_NOTIFICATION).append_(string_)), this, this.commonStrings.ADD);
            }
            this.permanentGameNotification.add(string_, seconds, basicColor);
            this.circularIndexUtil.setSize(this.permanentGameNotification.getSize());
        }
        else
        {
            this.gameNotification.add(string_, seconds, basicColor);
        }
        }
    

        public override void processTick()
        {
        if (this.timeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime))
        {
            GameAdState gameAdState = GameAdStateFactory.getInstance().getCurrentInstance();
            if (gameAdState.isShowingAtLocation(this.getLocation()))
            {
                this.offsetY = -54;
            }
            else
            {
                this.offsetY = 0;
            }
            if (this.gameNotification.getSize() > 0)
            {
                this.setAndRemove();
            }
            else if (this.permanentGameNotification.getSize() > 0)
            {
                this.setNextUnremoveable();
            }
            else
            {
                this.string_ = this.EMPTY_STRING;
            }
        }
        }
    

        public void setAndRemove()
        {
        this.string_ = ((String)(Object)(this.gameNotification.stringList.removeAt(0)));
        this.processor = this.setAndRemoveProcessor;
        }
    

        public virtual void setAndRemoveProcess()
        {
        this.setX((this.displayInfo.getLastWidth() - this.width) >> 1);
        this.point.setX(this.getX());
        this.point.setY(this.getY());
        Object time = ((Object)(this.gameNotification.timeList.removeAt(0)));
        int32 iTime = JR.intValue(time) * 1000;
        if (iTime == 0)
        {
            iTime = 500;
        }
        this.timeDelayHelper.delay = iTime;
        this.setBasicColorP(((BasicColor)(Object)(this.gameNotification.colorList.removeAt(0))));
        }
    

        public void setNextUnremoveable()
        {
        int32 index = this.circularIndexUtil.getIndex();
        this.string_ = ((String)(Object)(this.permanentGameNotification.stringList.objectArray[index]));
        this.processor = this.nextUnremoveableProcessor;
        }
    

        public virtual void setNextUnremoveableProcess()
        {
        int32 index = this.circularIndexUtil.getIndex();
        this.setX((this.displayInfo.getLastWidth() - this.width) >> 1);
        this.point.setX(this.getX());
        this.point.setY(this.getY());
        Object time = ((Object)(this.permanentGameNotification.timeList.objectArray[index]));
        this.timeDelayHelper.delay = JR.intValue(time) * 1000;
        this.setBasicColorP(((BasicColor)(Object)(this.permanentGameNotification.colorList.objectArray[index])));
        this.circularIndexUtil.next();
        }
    

        public override void clear()
        {
        this.gameNotification.clear();
        this.permanentGameNotification.clear();
        }
    

        public override void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        base.paintString(graphics, this.string_);
        }
    }
}

