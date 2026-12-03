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

    public class GeographicMapCellPositionEventHandler : BasicEventHandler
    {
        public BasicArrayList list;
        public static GeographicMapCellPositionEventHandler instance;

        static this()
        {
            GeographicMapCellPositionEventHandler.instance = new GeographicMapCellPositionEventHandler();
        }

        public void jfields_GeographicMapCellPositionEventHandler()
        {
            this.list = new BasicArrayListD();
        }
    

        public static GeographicMapCellPositionEventHandler getInstance()
        {
        return GeographicMapCellPositionEventHandler.instance;
        }
    

        public this()
        {
            this.jfields_GeographicMapCellPositionEventHandler();
        }
    

        public virtual void addListener(MiniMapLayer miniMapLayer)
        {
        if (!(this.list.contains(miniMapLayer)))
        {
            this.list.add(miniMapLayer);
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
                MiniMapLayer miniMapLayer = ((MiniMapLayer)(Object)(this.list.get(index)));
                miniMapLayer.onGeographicMapCellPositionEvent(((GeographicMapCellPositionEvent)(Object)(eventObject)));
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        base.fireEvent(eventObject);
        }
    

        public virtual void fireRemoveEvent(AllBinaryEventObject eventObject)
        {
        BasicArrayList list = this.eventListenerInterfaceList;
        for (int32 index = this.list.size(); (--index) >= 0; )
        {
            {
                MiniMapLayer miniMapLayer = ((MiniMapLayer)(Object)(this.list.get(index)));
                miniMapLayer.onRemoveGeographicMapCellPositionEvent(((GeographicMapCellPositionEvent)(Object)(eventObject)));
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        EventListenerInterface eventListenerInterface = null;
        GeographicMapCellPositionEventListenerInterface geographicMapCellPositionEventListenerInterface = null;
        int32 size = list.size();
        for (int32 index = 0; index < size; index++)
        {
            {
                eventListenerInterface = ((EventListenerInterface)(Object)(list.get(index)));
                geographicMapCellPositionEventListenerInterface = (((GeographicMapCellPositionEventListenerInterface)(Object)(eventListenerInterface)));
                geographicMapCellPositionEventListenerInterface.onRemoveGeographicMapCellPositionEvent(((GeographicMapCellPositionEvent)(Object)(eventObject)));
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        GeographicMapCellPositionEventListenerInterface geographicMapCellPositionEventListenerInterface = (((GeographicMapCellPositionEventListenerInterface)(Object)(eventListenerInterface)));
        geographicMapCellPositionEventListenerInterface.onGeographicMapCellPositionEvent(((GeographicMapCellPositionEvent)(Object)(eventObject)));
        }
    }
}

