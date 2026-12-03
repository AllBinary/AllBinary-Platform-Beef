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

    public class GameLevelDisplayChangeEventListenersFactory
    {
        public BasicArrayList list;
        public static GameLevelDisplayChangeEventListenersFactory instance;

        static this()
        {
            GameLevelDisplayChangeEventListenersFactory.instance = new GameLevelDisplayChangeEventListenersFactory();
        }

        public this()
        {
            this.jfields_GameLevelDisplayChangeEventListenersFactory();
        }

        public void jfields_GameLevelDisplayChangeEventListenersFactory()
        {
            this.list = new BasicArrayListD();
        }
    

        public static GameLevelDisplayChangeEventListenersFactory getInstance()
        {
        return GameLevelDisplayChangeEventListenersFactory.instance;
        }
    

        public void add(DisplayChangeEventListener displayChangeEventListener)
        {
        this.list.add(displayChangeEventListener);
        DisplayChangeEventHandler.getInstance().addListenerInterface(displayChangeEventListener);
        }
    

        public void clear()
        {
        BasicEventHandler displayChangeEventHandler = DisplayChangeEventHandler.getInstance();
        DisplayChangeEventListener displayChangeEventListener = null;
        for (int32 index = this.list.size(); (--index) >= 0; )
        {
            displayChangeEventListener = ((DisplayChangeEventListener)(Object)(this.list.objectArray[index]));
            displayChangeEventHandler.removeListener(displayChangeEventListener);
        }
        this.list.clear();
        }
    }
}

