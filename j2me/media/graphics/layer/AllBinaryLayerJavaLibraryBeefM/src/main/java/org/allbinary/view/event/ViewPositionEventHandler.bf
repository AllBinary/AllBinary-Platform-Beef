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

    public class ViewPositionEventHandler : BasicEventHandler
    {
        public BasicArrayList list;
        public static ViewPositionEventHandler SINGLETON;

        static this()
        {
            ViewPositionEventHandler.SINGLETON = new ViewPositionEventHandler();
        }

        public void jfields_ViewPositionEventHandler()
        {
            this.list = new BasicArrayListD();
        }
    

        public static ViewPositionEventHandler getInstance()
        {
        return ViewPositionEventHandler.SINGLETON;
        }
    

        public this()
        {
            this.jfields_ViewPositionEventHandler();
        }
    

        public virtual void addListener(AllBinaryLayer layerInterface)
        {
        if (!(this.list.contains(layerInterface)))
        {
            this.list.add(layerInterface);
        }
        }
    

        public override void removeAllListeners()
        {
        this.list.clear();
        base.removeAllListeners();
        }
    

        public override void removeListener(EventListenerInterface eventListenerInterface)
        {
        this.list.remove(eventListenerInterface);
        base.removeListener(eventListenerInterface);
        }
    

        public override void fireEvent(AllBinaryEventObject eventObject)
        {
        for (int32 index = this.list.size(); (--index) >= 0; )
        {
            {
                AllBinaryLayer layerInterface = ((AllBinaryLayer)(Object)(this.list.objectArray[index]));
                layerInterface.onChangeEvent(((ViewPositionEvent)(Object)(eventObject)));
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        base.fireEvent(eventObject);
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        ViewPositionEventListenerInterface viewPositionEventListenerInterface = (((ViewPositionEventListenerInterface)(Object)(eventListenerInterface)));
        viewPositionEventListenerInterface.onChangeEvent(((ViewPositionEvent)(Object)(eventObject)));
        }
    }
}

