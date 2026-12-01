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

    public class UpKeyEventHandler : UpKeyEventHandlerBase
    {
        public LocalPlayerInputIdFactory playerInputIdFactory;
        public static UpKeyEventHandler instance;
        public static UpKeyEventHandlerBase[] instanceArray;

        static this()
        {
            UpKeyEventHandler.instance = new UpKeyEventHandler();
            UpKeyEventHandler.instanceArray = new UpKeyEventHandlerBase[] (new UpKeyEventHandlerBase(), new UpKeyEventHandlerBase(), new UpKeyEventHandlerBase(), new UpKeyEventHandlerBase(), new UpKeyEventHandlerBase(), new UpKeyEventHandlerBase());
        }

        public void jfields_UpKeyEventHandler()
        {
            this.playerInputIdFactory = LocalPlayerInputIdFactory.getInstance();
        }
    

        public static UpKeyEventHandler getInstance()
        {
        return UpKeyEventHandler.instance;
        }
    

        public virtual UpKeyEventHandlerBase getInstanceForDevice(int32 deviceId)
        {
        int32 playerInputId = this.playerInputIdFactory.getPlayerForDevice(deviceId);
        return UpKeyEventHandler.instanceArray[playerInputId];
        }
    

        public virtual UpKeyEventHandlerBase getInstanceForPlayer(int32 playerInputId)
        {
        return UpKeyEventHandler.instanceArray[playerInputId];
        }
    

        public this()
        {
            this.jfields_UpKeyEventHandler();
        }
    

        public override void removeAllListeners()
        {
        base.removeAllListeners();
        for (int32 index = ((int32)UpKeyEventHandler.instanceArray.Count) - 1; index >= 0; index--)
        {
            UpKeyEventHandler.instanceArray[index].removeAllListeners();
        }
        }
    

        public override void removeListenerSingleThreaded(EventListenerInterface eventListenerInterface)
        {
        base.removeListenerSingleThreaded(eventListenerInterface);
        for (int32 index = ((int32)UpKeyEventHandler.instanceArray.Count) - 1; index >= 0; index--)
        {
            UpKeyEventHandler.instanceArray[index].removeListenerSingleThreaded(eventListenerInterface);
        }
        }
    

        public override void removeListener(EventListenerInterface eventListenerInterface)
        {
        base.removeListener(eventListenerInterface);
        for (int32 index = ((int32)UpKeyEventHandler.instanceArray.Count) - 1; index >= 0; index--)
        {
            UpKeyEventHandler.instanceArray[index].removeListener(eventListenerInterface);
        }
        }
    }
}

