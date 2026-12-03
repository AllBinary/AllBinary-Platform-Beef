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

    public class LayerManagerEventHandler : BasicEventHandler
    {
        public BasicArrayList list;
        public String CREATE;
        public String DELETE;
        public static LayerManagerEventHandler instance;

        static this()
        {
            LayerManagerEventHandler.instance = new LayerManagerEventHandler();
        }

        public void jfields_LayerManagerEventHandler()
        {
            this.list = new BasicArrayListD();
            this.CREATE = "Create";
            this.DELETE = "Delete";
        }
    

        public static LayerManagerEventHandler getInstance()
        {
        return LayerManagerEventHandler.instance;
        }
    

        public this()
        {
            this.jfields_LayerManagerEventHandler();
        }
    

        public virtual void addListener(LayerManagerEventListener layerManagerEventListener)
        {
        if (!(this.list.contains(layerManagerEventListener)))
        {
            this.list.add(layerManagerEventListener);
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
                LayerManagerEventListener layerManagerEventListener = ((LayerManagerEventListener)(Object)(this.list.objectArray[index]));
                layerManagerEventListener.onCreateLayerManagerEvent(((LayerManagerEvent)(Object)(eventObject)));
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        base.fireEvent(eventObject);
        }
    

        public virtual void fireDeleteEvent(AllBinaryEventObject eventObject)
        {
        for (int32 index = this.list.size(); (--index) >= 0; )
        {
            {
                LayerManagerEventListener layerManagerEventListener = ((LayerManagerEventListener)(Object)(this.list.objectArray[index]));
                layerManagerEventListener.onDeleteLayerManagerEvent(((LayerManagerEvent)(Object)(eventObject)));
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        BasicArrayList eventListenerInterfaceList = this.eventListenerInterfaceList;
        EventListenerInterface eventListenerInterface = null;
        LayerManagerEventListenerInterface layerManagerEventListenerInterface = null;
        int32 listenerIndex = 0;
        while (listenerIndex < eventListenerInterfaceList.size())
        {
            {
                eventListenerInterface = ((EventListenerInterface)(Object)(eventListenerInterfaceList.objectArray[listenerIndex]));
                layerManagerEventListenerInterface = (((LayerManagerEventListenerInterface)(Object)(eventListenerInterface)));
                layerManagerEventListenerInterface.onDeleteLayerManagerEvent(((LayerManagerEvent)(Object)(eventObject)));
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
            listenerIndex++;
        }
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        LayerManagerEventListenerInterface layerManagerEventListenerInterface = (((LayerManagerEventListenerInterface)(Object)(eventListenerInterface)));
        layerManagerEventListenerInterface.onCreateLayerManagerEvent(((LayerManagerEvent)(Object)(eventObject)));
        }
    }
}

