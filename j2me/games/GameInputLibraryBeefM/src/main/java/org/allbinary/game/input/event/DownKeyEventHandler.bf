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

    public class DownKeyEventHandler : DownKeyEventHandlerBase
    {
        public LocalPlayerInputIdFactory playerInputIdFactory;
        public static DownKeyEventHandler instance;
        public static DownKeyEventHandlerBase[] instanceArray;

        static this()
        {
            DownKeyEventHandler.instance = new DownKeyEventHandler();
            DownKeyEventHandler.instanceArray = new DownKeyEventHandlerBase[] (new DownKeyEventHandlerBase(), new DownKeyEventHandlerBase(), new DownKeyEventHandlerBase(), new DownKeyEventHandlerBase(), new DownKeyEventHandlerBase(), new DownKeyEventHandlerBase());
        }

        public void jfields_DownKeyEventHandler()
        {
            this.playerInputIdFactory = LocalPlayerInputIdFactory.getInstance();
        }
    

        public static DownKeyEventHandler getInstance()
        {
        return DownKeyEventHandler.instance;
        }
    

        public virtual DownKeyEventHandlerBase getInstanceForDevice(int32 deviceId)
        {
        int32 playerInputId = this.playerInputIdFactory.getPlayerForDevice(deviceId);
        return DownKeyEventHandler.instanceArray[playerInputId];
        }
    

        public virtual DownKeyEventHandlerBase getInstanceForPlayer(int32 playerInputId)
        {
        return DownKeyEventHandler.instanceArray[playerInputId];
        }
    

        public this()
        {
            this.jfields_DownKeyEventHandler();
        }
    

        public override void removeAllListeners()
        {
        base.removeAllListeners();
        for (int32 index = ((int32)DownKeyEventHandler.instanceArray.Count) - 1; index >= 0; index--)
        {
            DownKeyEventHandler.instanceArray[index].removeAllListeners();
        }
        }
    

        public override void removeListenerSingleThreaded(EventListenerInterface eventListenerInterface)
        {
        base.removeListenerSingleThreaded(eventListenerInterface);
        for (int32 index = ((int32)DownKeyEventHandler.instanceArray.Count) - 1; index >= 0; index--)
        {
            DownKeyEventHandler.instanceArray[index].removeListenerSingleThreaded(eventListenerInterface);
        }
        }
    

        public override void removeListener(EventListenerInterface eventListenerInterface)
        {
        base.removeListener(eventListenerInterface);
        for (int32 index = ((int32)DownKeyEventHandler.instanceArray.Count) - 1; index >= 0; index--)
        {
            DownKeyEventHandler.instanceArray[index].removeListener(eventListenerInterface);
        }
        }
    }
}

