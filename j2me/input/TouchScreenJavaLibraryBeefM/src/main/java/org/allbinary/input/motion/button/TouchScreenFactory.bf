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

    public class TouchScreenFactory
    {
        public LogUtil logUtil;
        public bool touch;
        public bool multiTouch;
        public bool multiTouchDistinct;
        public TouchScreenType touchScreenType;
        public static TouchScreenFactory SINGLETON;

        static this()
        {
            TouchScreenFactory.SINGLETON = new TouchScreenFactory();
        }

        public void jfields_TouchScreenFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.touchScreenType = TouchScreenTypesFactory.getInstance().NOTOUCH;
        }
    

        public this()
        {
            this.jfields_TouchScreenFactory();
        {
            this.setTouch(true);
            this.setMultiTouch(false);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, TouchScreenFactory.SINGLETON, commonStrings.GET_INSTANCE, e);
        }
        }
    

        public static TouchScreenFactory getInstance()
        {
        return TouchScreenFactory.SINGLETON;
        }
    

        public virtual void setMultiTouch(bool multiTouch)
        {
        this.multiTouch = multiTouch;
        }
    

        public virtual bool isMultiTouch()
        {
        return this.multiTouch;
        }
    

        public virtual void setTouch(bool touch)
        {
        this.touch = touch;
        }
    

        public virtual bool isTouch()
        {
        return this.touch;
        }
    

        public virtual void setMultiTouchDistinct(bool multiTouchDistinct)
        {
        this.multiTouchDistinct = multiTouchDistinct;
        }
    

        public virtual bool isMultiTouchDistinct()
        {
        return this.multiTouchDistinct;
        }
    

        public virtual void setTouchScreenType(TouchScreenType touchScreenType)
        {
        this.touchScreenType = touchScreenType;
        }
    

        public virtual TouchScreenType getTouchScreenType()
        {
        return this.touchScreenType;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("TouchScreen: ");
        stringBuffer.appendboolean(this.isTouch());
        stringBuffer.append_(" MultiTouch: ");
        stringBuffer.appendboolean(this.isMultiTouch());
        stringBuffer.append_(" Distinct MultiTouch: ");
        stringBuffer.appendboolean(this.isMultiTouchDistinct());
        stringBuffer.append_(" TouchScreenType: ");
        stringBuffer.append_(StringUtil.getInstance().toString(this.getTouchScreenType()));
        return JR.toString(stringBuffer);
        }
    }
}

