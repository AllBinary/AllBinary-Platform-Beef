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

    public class PressGameKeyEventHandler : BasicEventHandler
    {
        public BasicArrayList list;
        public static PressGameKeyEventHandler instance;

        static this()
        {
            PressGameKeyEventHandler.instance = new PressGameKeyEventHandler();
        }

        public void jfields_PressGameKeyEventHandler()
        {
            this.list = new BasicArrayListD();
        }
    

        public static PressGameKeyEventHandler getInstance()
        {
        return PressGameKeyEventHandler.instance;
        }
    

        public this()
        {
            this.jfields_PressGameKeyEventHandler();
        }
    

        public virtual void addListener(PlayerGameInput playerGameInput)
        {
        if (!(this.list.contains(playerGameInput)))
        {
            this.list.add(playerGameInput);
        }
        }
    

        public override void removeAllListeners()
        {
        this.list.clear();
        base.removeAllListeners();
        }
    

        public override void removeListener(EventListenerInterface eventListenerInterface)
        {
        this.list.remove(eventListenerInterface);
        base.removeListener(eventListenerInterface);
        }
    

        public override void fireEvent(AllBinaryEventObject eventObject)
        {
        for (int32 index = this.list.size(); (--index) >= 0; )
        {
            {
                PlayerGameInput playerGameInput = ((PlayerGameInput)(Object)(this.list.objectArray[index]));
                playerGameInput.onPressGameKeyEvent(((GameKeyEvent)(Object)(eventObject)));
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        base.fireEvent(eventObject);
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        PressGameKeyEventListenerInterface pressGameKeyEventListenerInterface = (((PressGameKeyEventListenerInterface)(Object)(eventListenerInterface)));
        pressGameKeyEventListenerInterface.onPressGameKeyEvent(((GameKeyEvent)(Object)(eventObject)));
        }
    }
}

