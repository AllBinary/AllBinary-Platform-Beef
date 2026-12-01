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

    public class VirtualKeyboardAPI3 : VirtualKeyboard, VirtualKeyboardEventListenerInterface
    {
        public bool virtualKeyboard;
        public Activity activity;
        public Runnable showVirtualKeyboardRunnable;
        public Runnable hideVirtualKeyboardRunnable;
        public static int32 MAX_API;
        public static int32 MIN_API;

        static this()
        {
            VirtualKeyboardAPI3.MAX_API = JInteger.MAX_VALUE;
            VirtualKeyboardAPI3.MIN_API = 3;
        }
    

        public this(Activity activity) : base()
        {
        
        this.activity = activity;
        this.showVirtualKeyboardRunnable = new ShowVirtualKeyboardRunnable(this.activity);
        this.hideVirtualKeyboardRunnable = new HideVirtualKeyboardRunnable(this.activity);
        VirtualKeyboardEventHandler virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance();
        virtualKeyboardEventHandler.removeAllListeners();
        virtualKeyboardEventHandler.addListenerInterface(this);
        }
    

        public override void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public override void onVirtualKeyboardEvent(VirtualKeyboardEvent virtualKeyboardEvent)
        {
        Object isShow = ((Object)(virtualKeyboardEvent.getSource()));
        if (JR.booleanValue(isShow))
        {
            this.showVirtualKeyboard();
        }
        else
        {
            this.hideVirtualKeyboard();
        }
        }
    

        public override void forceHide()
        {
        this.hideVirtualKeyboard();
        }
    

        public override void hide()
        {
        if (this.virtualKeyboard)
        {
            this.forceHide();
        }
        }
    

        public void showVirtualKeyboard()
        {
        this.activity.runOnUiThread(this.showVirtualKeyboardRunnable);
        this.virtualKeyboard = true;
        }
    

        public void hideVirtualKeyboard()
        {
        this.activity.runOnUiThread(this.hideVirtualKeyboardRunnable);
        this.virtualKeyboard = false;
        }
    }
}

