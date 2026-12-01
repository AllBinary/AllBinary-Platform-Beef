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

    public class VirtualKeyboardAPI1 : VirtualKeyboard, VirtualKeyboardEventListenerInterface
    {
        public static int32 MIN_API;
        public static int32 MAX_API;

        static this()
        {
            VirtualKeyboardAPI1.MIN_API = 1;
            VirtualKeyboardAPI1.MAX_API = 2;
        }
    

        public this(Activity activity)
        {
        }
    

        public override void onVirtualKeyboardEvent(VirtualKeyboardEvent virtualKeyboardEvent)
        {
        base.onVirtualKeyboardEvent(virtualKeyboardEvent);
        }
    

        public override void onEvent(AllBinaryEventObject eventObject)
        {
        base.onEvent(eventObject);
        }
    }
}

