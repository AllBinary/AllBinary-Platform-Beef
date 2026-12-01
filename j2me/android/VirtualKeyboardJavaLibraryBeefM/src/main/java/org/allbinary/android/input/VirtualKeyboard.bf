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

    public class VirtualKeyboard
    {
        public static VirtualKeyboard NULL_VIRTUAL_KEYBOARD;

        static this()
        {
            VirtualKeyboard.NULL_VIRTUAL_KEYBOARD = new VirtualKeyboard();
        }

        public this()
        {
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onVirtualKeyboardEvent(VirtualKeyboardEvent virtualKeyboardEvent)
        {
        }
    

        public virtual void forceHide()
        {
        }
    

        public virtual void hide()
        {
        }
    }
}

