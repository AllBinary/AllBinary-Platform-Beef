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

    public class CurrentlyPressedTouchButtonSingletonDebug : CurrentlyPressedTouchButtonSingleton
    {
        public String string_;
        public String listString;
        public String appendText;
        public String PRESSED_AND_FIRED;
        public String PRESSED_AND_NOT_FIRED;
        public String ASSOCIATED_RELEASED_AND_FIRED;
        public String RELEASED_AND_FIRED;
        public String RELEASED_AND_FIRED_2;
        public String RELEASED_AND_NOT_FIRED;
        public static CurrentlyPressedTouchButtonSingletonDebug instanceC;

        static this()
        {
            CurrentlyPressedTouchButtonSingletonDebug.instanceC = new CurrentlyPressedTouchButtonSingletonDebug();
        }

        public this()
        {
            this.jfields_CurrentlyPressedTouchButtonSingletonDebug();
        }

        public void jfields_CurrentlyPressedTouchButtonSingletonDebug()
        {
            this.string_ = StringUtil.getInstance().EMPTY_STRING;
            this.listString = StringUtil.getInstance().EMPTY_STRING;
            this.appendText = StringUtil.getInstance().EMPTY_STRING;
            this.PRESSED_AND_FIRED = "pressed & fired";
            this.PRESSED_AND_NOT_FIRED = "pressed in button but not fired";
            this.ASSOCIATED_RELEASED_AND_FIRED = "assoc. rel & fired";
            this.RELEASED_AND_FIRED = "rel & fired 1";
            this.RELEASED_AND_FIRED_2 = "rel & fired 2";
            this.RELEASED_AND_NOT_FIRED = "rel & not fired";
        }
    

        public static CurrentlyPressedTouchButtonSingleton getInstance()
        {
        return CurrentlyPressedTouchButtonSingletonDebug.instanceC;
        }
    

        public void appendTouchButtonInput(String append_, TouchButtonInput touchButtonInput)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(JR.toString(touchButtonInput));
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_(append_);
        this.appendText = JR.toString(stringBuffer);
        this.string_ = JR.toString(new StringMaker().append_(this.listString).append_(this.appendText));
        }
    

        public void append_(String append_)
        {
        this.appendText = JR.toString(new StringMaker().append_(this.appendText).append_(append_));
        this.string_ = JR.toString(new StringMaker().append_(this.listString).append_(this.appendText));
        }
    

        public virtual void clearLog(int32 x, int32 y)
        {
        this.appendText = JR.toString(new StringMaker().append_(GPoint.toStringStatic(x, y, 0)).append_(CommonSeps.getInstance().SPACE));
        this.string_ = JR.toString(new StringMaker().append_(this.listString).append_(this.appendText));
        }
    

        public virtual void releaseAndNotFired()
        {
        this.append_(this.RELEASED_AND_NOT_FIRED);
        }
    

        public virtual void releaseAndFired(TouchButtonInput touchButtonInput)
        {
        this.appendTouchButtonInput(this.RELEASED_AND_FIRED, touchButtonInput);
        }
    

        public virtual void releaseAndFired2(TouchButtonInput touchButtonInput)
        {
        this.appendTouchButtonInput(this.RELEASED_AND_FIRED_2, touchButtonInput);
        }
    

        public virtual void releaseAndFiredAssociated(TouchButtonInput touchButtonInput)
        {
        this.appendTouchButtonInput(this.ASSOCIATED_RELEASED_AND_FIRED, touchButtonInput);
        }
    

        public virtual void pressedAndFired(TouchButtonInput touchButtonInput)
        {
        this.appendTouchButtonInput(this.PRESSED_AND_FIRED, touchButtonInput);
        }
    

        public virtual void pressedAndNotFired(TouchButtonInput touchButtonInput)
        {
        this.appendTouchButtonInput(this.PRESSED_AND_NOT_FIRED, touchButtonInput);
        }
    

        public override TouchButtonInput removeAt(int32 index)
        {
        TouchButtonInput touchButtonInput = base.removeAt(index);
        this.listString = JR.toString(this.list);
        this.string_ = JR.toString(new StringMaker().append_(this.listString).append_(this.appendText));
        return touchButtonInput;
        }
    

        public override bool remove(TouchButtonInput touchButtonInput)
        {
        bool isRemoved = base.remove(touchButtonInput);
        this.listString = JR.toString(this.list);
        this.string_ = JR.toString(new StringMaker().append_(this.listString).append_(this.appendText));
        return isRemoved;
        }
    

        public override void add(TouchButtonInput touchButtonInput)
        {
        base.add(touchButtonInput);
        this.listString = JR.toString(this.list);
        this.string_ = JR.toString(new StringMaker().append_(this.listString).append_(this.appendText));
        }
    

        public override String toString()
        {
        return this.string_;
        }
    }
}

