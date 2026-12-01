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

    public class UpGameKeyEventHandler : UpGameKeyEventHandlerBase
    {
        public LocalPlayerInputIdFactory playerInputIdFactory;
        public static UpGameKeyEventHandler instance;
        public static UpGameKeyEventHandlerBase[] instanceArray;

        static this()
        {
            UpGameKeyEventHandler.instance = new UpGameKeyEventHandler();
            UpGameKeyEventHandler.instanceArray = new UpGameKeyEventHandlerBase[] (new UpGameKeyEventHandlerBase(), new UpGameKeyEventHandlerBase(), new UpGameKeyEventHandlerBase(), new UpGameKeyEventHandlerBase(), new UpGameKeyEventHandlerBase(), new UpGameKeyEventHandlerBase());
        }

        public void jfields_UpGameKeyEventHandler()
        {
            this.playerInputIdFactory = LocalPlayerInputIdFactory.getInstance();
        }
    

        public static UpGameKeyEventHandler getInstance()
        {
        return UpGameKeyEventHandler.instance;
        }
    

        public virtual UpGameKeyEventHandlerBase getInstanceForDevice(int32 deviceId)
        {
        int32 playerInputId = this.playerInputIdFactory.getPlayerForDevice(deviceId);
        return UpGameKeyEventHandler.instanceArray[playerInputId];
        }
    

        public virtual UpGameKeyEventHandlerBase getInstanceForPlayer(int32 playerInputId)
        {
        return UpGameKeyEventHandler.instanceArray[playerInputId];
        }
    

        public this()
        {
            this.jfields_UpGameKeyEventHandler();
        }
    

        public override void removeAllListeners()
        {
        base.removeAllListeners();
        for (int32 index = ((int32)UpGameKeyEventHandler.instanceArray.Count) - 1; index >= 0; index--)
        {
            UpGameKeyEventHandler.instanceArray[index].removeAllListeners();
        }
        }
    

        public override void removeListenerSingleThreaded(EventListenerInterface eventListenerInterface)
        {
        base.removeListenerSingleThreaded(eventListenerInterface);
        for (int32 index = ((int32)UpGameKeyEventHandler.instanceArray.Count) - 1; index >= 0; index--)
        {
            UpGameKeyEventHandler.instanceArray[index].removeListenerSingleThreaded(eventListenerInterface);
        }
        }
    

        public override void removeListener(EventListenerInterface eventListenerInterface)
        {
        base.removeListener(eventListenerInterface);
        for (int32 index = ((int32)UpGameKeyEventHandler.instanceArray.Count) - 1; index >= 0; index--)
        {
            UpGameKeyEventHandler.instanceArray[index].removeListener(eventListenerInterface);
        }
        }
    }
}

