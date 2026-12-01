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
        public bool multiTouch;
        public bool touch;
        public TouchScreenType touchScreenType;
        public static TouchScreenFactory SINGLETON;

        static this()
        {
            TouchScreenFactory.SINGLETON = new TouchScreenFactory();
        }

        public void jfields_TouchScreenFactory()
        {
            this.touchScreenType = TouchScreenTypesFactory.getInstance().NOTOUCH;
        }
    

        public this()
        {
            this.jfields_TouchScreenFactory();
        }
    

        public static TouchScreenFactory getInstance()
        {
        return TouchScreenFactory.SINGLETON;
        }
    

        public virtual bool isMultiTouch()
        {
        return this.multiTouch;
        }
    

        public virtual void setTouch(bool touch)
        {
        }
    

        public virtual bool isTouch()
        {
        return this.touch;
        }
    

        public virtual TouchScreenType getTouchScreenType()
        {
        return this.touchScreenType;
        }
    }
}

