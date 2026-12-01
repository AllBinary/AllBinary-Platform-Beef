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

    public class ShakeEventFactory
    {
        public ShakeEvent MICRO;
        public ShakeEvent SMALL;
        public ShakeEvent MEDIUM;
        public ShakeEvent LARGE;
        public static ShakeEventFactory instance;

        static this()
        {
            ShakeEventFactory.instance = new ShakeEventFactory();
        }

        public this()
        {
            this.jfields_ShakeEventFactory();
        }

        public void jfields_ShakeEventFactory()
        {
            this.MICRO = new ShakeEvent();
            this.SMALL = new ShakeEvent();
            this.MEDIUM = new ShakeEvent();
            this.LARGE = new ShakeEvent();
        }
    

        public static ShakeEventFactory getInstance()
        {
        return ShakeEventFactory.instance;
        }
    

        public virtual void init()
        {
        }
    }
}

