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

    public class GameKeyEventHandler
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public PressGameKeyEventHandler pressGameKeyEventHandler;
        public UpGameKeyEventHandler upGameKeyEventHandler;
        public DownGameKeyEventHandler downGameKeyEventHandler;
        public static GameKeyEventHandler instance;

        static this()
        {
            GameKeyEventHandler.instance = new GameKeyEventHandler();
        }

        public this()
        {
            this.jfields_GameKeyEventHandler();
        }

        public void jfields_GameKeyEventHandler()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.pressGameKeyEventHandler = PressGameKeyEventHandler.getInstance();
            this.upGameKeyEventHandler = UpGameKeyEventHandler.getInstance();
            this.downGameKeyEventHandler = DownGameKeyEventHandler.getInstance();
        }
    

        public static GameKeyEventHandler getInstance()
        {
        return GameKeyEventHandler.instance;
        }
    

        public virtual void removeAllListeners()
        {
        this.pressGameKeyEventHandler.removeAllListeners();
        this.upGameKeyEventHandler.removeAllListeners();
        this.downGameKeyEventHandler.removeAllListeners();
        }
    

        public virtual void addListenerForPlayer(EventListenerInterface eventListenerInterface, int32 playerInputId)
        {
        this.logUtil.putF(JR.toString(eventListenerInterface), this, this.commonStrings.ADD_LISTENER);
        this.pressGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface);
        this.upGameKeyEventHandler.getInstanceForPlayer(playerInputId).addListenerSingleThreaded(eventListenerInterface);
        this.downGameKeyEventHandler.getInstanceForPlayer(playerInputId).addListenerSingleThreaded(eventListenerInterface);
        }
    

        public virtual void addListener(EventListenerInterface eventListenerInterface)
        {
        this.logUtil.putF(JR.toString(eventListenerInterface), this, this.commonStrings.ADD_LISTENER);
        this.pressGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface);
        this.upGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface);
        this.downGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface);
        }
    

        public virtual void removeListener(EventListenerInterface eventListenerInterface)
        {
        this.logUtil.putF(JR.toString(eventListenerInterface), this, this.commonStrings.REMOVE_LISTENER);
        this.pressGameKeyEventHandler.removeListenerSingleThreaded(eventListenerInterface);
        this.upGameKeyEventHandler.removeListenerSingleThreaded(eventListenerInterface);
        this.downGameKeyEventHandler.removeListenerSingleThreaded(eventListenerInterface);
        }
    }
}

