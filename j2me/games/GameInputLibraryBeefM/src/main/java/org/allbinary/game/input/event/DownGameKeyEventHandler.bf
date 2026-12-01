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

    public class DownGameKeyEventHandler : DownGameKeyEventHandlerBase
    {
        public LocalPlayerInputIdFactory playerInputIdFactory;
        public static DownGameKeyEventHandler instance;
        public static DownGameKeyEventHandlerBase[] instanceArray;

        static this()
        {
            DownGameKeyEventHandler.instance = new DownGameKeyEventHandler();
            DownGameKeyEventHandler.instanceArray = new DownGameKeyEventHandlerBase[] (new DownGameKeyEventHandlerBase(), new DownGameKeyEventHandlerBase(), new DownGameKeyEventHandlerBase(), new DownGameKeyEventHandlerBase(), new DownGameKeyEventHandlerBase(), new DownGameKeyEventHandlerBase());
        }

        public void jfields_DownGameKeyEventHandler()
        {
            this.playerInputIdFactory = LocalPlayerInputIdFactory.getInstance();
        }
    

        public static DownGameKeyEventHandler getInstance()
        {
        return DownGameKeyEventHandler.instance;
        }
    

        public virtual DownGameKeyEventHandlerBase getInstanceForDevice(int32 deviceId)
        {
        int32 playerInputId = this.playerInputIdFactory.getPlayerForDevice(deviceId);
        return DownGameKeyEventHandler.instanceArray[playerInputId];
        }
    

        public virtual DownGameKeyEventHandlerBase getInstanceForPlayer(int32 playerInputId)
        {
        return DownGameKeyEventHandler.instanceArray[playerInputId];
        }
    

        public this()
        {
            this.jfields_DownGameKeyEventHandler();
        }
    

        public override void removeAllListeners()
        {
        base.removeAllListeners();
        for (int32 index = ((int32)DownGameKeyEventHandler.instanceArray.Count) - 1; index >= 0; index--)
        {
            DownGameKeyEventHandler.instanceArray[index].removeAllListeners();
        }
        }
    

        public override void removeListenerSingleThreaded(EventListenerInterface eventListenerInterface)
        {
        base.removeListenerSingleThreaded(eventListenerInterface);
        for (int32 index = ((int32)DownGameKeyEventHandler.instanceArray.Count) - 1; index >= 0; index--)
        {
            DownGameKeyEventHandler.instanceArray[index].removeListenerSingleThreaded(eventListenerInterface);
        }
        }
    

        public override void removeListener(EventListenerInterface eventListenerInterface)
        {
        base.removeListener(eventListenerInterface);
        for (int32 index = ((int32)DownGameKeyEventHandler.instanceArray.Count) - 1; index >= 0; index--)
        {
            DownGameKeyEventHandler.instanceArray[index].removeListener(eventListenerInterface);
        }
        }
    }
}

