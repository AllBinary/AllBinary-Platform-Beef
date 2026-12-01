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

    public class VirtualKeyboardFactory
    {
        public static VirtualKeyboard virtualKeyboard;

        static this()
        {
            VirtualKeyboardFactory.virtualKeyboard = VirtualKeyboard.NULL_VIRTUAL_KEYBOARD;
        }

        public this()
        {
        }
    

        public static void init(Activity activity)
        {
        int32 SDK_VERSION = AndroidInfoFactory.getInstance().getVersion();
        if (SDK_VERSION <= 2)
        {
            VirtualKeyboardFactory.virtualKeyboard = new VirtualKeyboardAPI1(activity);
        }
        else
        {
            VirtualKeyboardFactory.virtualKeyboard = new VirtualKeyboardAPI3(activity);
        }
        }
    

        public static VirtualKeyboard getInstance()
        {
        return VirtualKeyboardFactory.virtualKeyboard;
        }
    }
}

