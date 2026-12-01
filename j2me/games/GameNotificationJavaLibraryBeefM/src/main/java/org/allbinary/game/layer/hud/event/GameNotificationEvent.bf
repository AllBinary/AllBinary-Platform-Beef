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

    public class GameNotificationEvent : AllBinaryEventObject
    {
        public String string_;
        public Object seconds;
        public BasicColor basicColor;
        public Object removeable;

        public void jfields_GameNotificationEvent()
        {
            this.string_ = StringUtil.getInstance().EMPTY_STRING;
            this.basicColor = BasicColorFactory.getInstance().BLACK;
        }
    

        public this(Object anyType, String string_, Object seconds, BasicColor basicColor, Object permanent) : base(anyType)
        {
            this.jfields_GameNotificationEvent();
        
        this.setString(string_);
        this.seconds = seconds;
        this.setBasicColorP(basicColor);
        this.removeable = permanent;
        }
    

        public virtual String getString()
        {
        return this.string_;
        }
    

        public virtual Object getSeconds()
        {
        return this.seconds;
        }
    

        public virtual BasicColor getBasicColorP()
        {
        return this.basicColor;
        }
    

        public virtual Object getPermanent()
        {
        return this.removeable;
        }
    

        public virtual void setString(String string_)
        {
        this.string_ = string_;
        }
    

        public virtual void setBasicColorP(BasicColor basicColor)
        {
        this.basicColor = basicColor;
        }
    }
}

