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

    public class DemoGameMidletStateFactory
    {
        public DemoGameMidletState NONE;
        public DemoGameMidletState START_DEMO;
        public DemoGameMidletState START_GAME;
        public DemoGameMidletState START_INPUT_MAPPING;
        public static DemoGameMidletStateFactory STATE;

        static this()
        {
            DemoGameMidletStateFactory.STATE = new DemoGameMidletStateFactory();
        }

        public void jfields_DemoGameMidletStateFactory()
        {
            this.NONE = new DemoGameMidletState();
            this.START_DEMO = new DemoGameMidletState();
            this.START_GAME = new DemoGameMidletState();
            this.START_INPUT_MAPPING = new DemoGameMidletState();
        }
    

        public this()
        {
            this.jfields_DemoGameMidletStateFactory();
        }
    

        public static DemoGameMidletStateFactory getInstance()
        {
        return DemoGameMidletStateFactory.STATE;
        }
    }
}

