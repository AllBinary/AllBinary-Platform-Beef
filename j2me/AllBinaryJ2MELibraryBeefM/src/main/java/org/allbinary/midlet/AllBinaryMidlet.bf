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

    public class AllBinaryMidlet : MIDlet, CommandListener
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String SET_DISPLAY;
        public String SETTING_;
        public String _DISPLAY_;
        public String SETTING_NO_TITLE;
        public ABHashtable hashtable;
        public bool midletDestroyed;
        public static Object NULL_ALLBINARY_MIDLET;

        static this()
        {
            AllBinaryMidlet.NULL_ALLBINARY_MIDLET = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_AllBinaryMidlet()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.SET_DISPLAY = "setDisplay";
            this.SETTING_ = "Setting: ";
            this._DISPLAY_ = " Display: ";
            this.SETTING_NO_TITLE = "Setting: No Title, Display: ";
            this.hashtable = StdUtil.getInstance().createHashtable();
        }
    

        public static AllBinaryMidlet getNullInstance()
        {
        if (JR.same(AllBinaryMidlet.NULL_ALLBINARY_MIDLET, NullUtil.getInstance().NULL_OBJECT))
        {
            AllBinaryMidlet.NULL_ALLBINARY_MIDLET = new AllBinaryMidlet();
        }
        return ((AllBinaryMidlet)(Object)(AllBinaryMidlet.NULL_ALLBINARY_MIDLET));
        }
    

        public this()
        {
            this.jfields_AllBinaryMidlet();
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, "AllBinaryMidlet::AllBinaryMidlet");
        }
    

        public virtual void setDisplay(Displayable newDisplay)
        {
        String title = StringUtil.getInstance().EMPTY_STRING;
        if (!JR.same(newDisplay, NullCanvas.NULL_CANVAS))
        {
            title = newDisplay.getTitle();
            this.logUtil.putF(JR.toString(new StringMaker().append_(this.SETTING_).append_(title).append_(this._DISPLAY_).append_(StringUtil.getInstance().toString(newDisplay))), this, this.SET_DISPLAY);
        }
        Display display = this.getDisplay();
        display.setCurrent(newDisplay);
        }
    

        public virtual Display getDisplay()
        {
        return Display.getDisplay(this);
        }
    

        public virtual Displayable getCurrentDisplayable()
        {
        return Display.getDisplay(this).getCurrent();
        }
    

        public virtual void setDestroyed(bool destroyed)
        {
        this.midletDestroyed = destroyed;
        }
    

        public virtual bool isDestroyed()
        {
        return this.midletDestroyed;
        }
    

        public override void startApp()
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public override void pauseApp()
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void destroyAppInRunnable(bool unconditional, bool isProgress)
        {
        }
    

        public override void destroyApp(bool unconditional)
        {
        String METHOD_NAME = "AllBinaryMidlet::destroyApp";
        {
            this.logUtil.putF(this.commonStrings.START, this, METHOD_NAME);
            PreLogUtil.put(Memory.getInfo(), this, METHOD_NAME);
            this.setDestroyed(true);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, METHOD_NAME, e);
        }
        }
    

        public virtual void setStartStateHashtable(ABHashtable hashtable)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(CommonLabels.getInstance().START_LABEL).append_(StringUtil.getInstance().toString(hashtable))), this, "setStartStateHashtable");
        this.hashtable = hashtable;
        }
    

        public virtual ABHashtable getStartStateHashtable()
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(CommonLabels.getInstance().START_LABEL).append_(StringUtil.getInstance().toString(this.hashtable))), this, "getStartStateHashtable");
        return this.hashtable;
        }
    

        public virtual ABHashtable getCurrentStateHashtable()
        {
        this.logUtil.putF(this.commonStrings.START, this, "getStateHashtable");
        return StdUtil.getInstance().NULL_TABLE;
        }
    

        public virtual void commandAction(Command command, Displayable displayable)
        {
        }
    }
}

