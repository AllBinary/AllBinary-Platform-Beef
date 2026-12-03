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

    public class VirtualKeyboardEventHandler : BasicEventHandler
    {
        public VirtualKeyboardEvent SHOW_EVENT;
        public VirtualKeyboardEvent HIDE_EVENT;
        public static VirtualKeyboardEventHandler gameKeyEventHandler;

        static this()
        {
            VirtualKeyboardEventHandler.gameKeyEventHandler = new VirtualKeyboardEventHandler();
        }

        public void jfields_VirtualKeyboardEventHandler()
        {
            this.SHOW_EVENT = new VirtualKeyboardEvent(BooleanFactory.getInstance().TRUE);
            this.HIDE_EVENT = new VirtualKeyboardEvent(BooleanFactory.getInstance().FALSE);
        }
    

        public this()
        {
            this.jfields_VirtualKeyboardEventHandler();
        }
    

        public static VirtualKeyboardEventHandler getInstance()
        {
        return VirtualKeyboardEventHandler.gameKeyEventHandler;
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        VirtualKeyboardEventListenerInterface virtualKeyboardEventListenerInterface = ((VirtualKeyboardEventListenerInterface)(Object)(eventListenerInterface));
        virtualKeyboardEventListenerInterface.onVirtualKeyboardEvent(((VirtualKeyboardEvent)(Object)(eventObject)));
        }
    

        public virtual void open()
        {
        {
            Thread.sleep(120);
            this.fireEvent(this.SHOW_EVENT);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "open", e);
        }
        }
    

        public virtual void close()
        {
        {
            Thread.sleep(120);
            this.fireEvent(this.HIDE_EVENT);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CLOSE, e);
        }
        }
    }
}

