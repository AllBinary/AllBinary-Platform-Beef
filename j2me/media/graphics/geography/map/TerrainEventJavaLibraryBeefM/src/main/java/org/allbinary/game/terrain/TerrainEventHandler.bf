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

    public class TerrainEventHandler : BasicEventHandler
    {
        public BasicArrayList list;
        public static ABHashtable hashtable;

        static this()
        {
            TerrainEventHandler.hashtable = StdUtil.getInstance().NULL_TABLE;
        }

        public void jfields_TerrainEventHandler()
        {
            this.list = new BasicArrayListD();
        }
    

        public static void init()
        {
        TerrainEventHandler.hashtable = StdUtil.getInstance().createHashtable();
        }
    

        public static TerrainEventHandler getInstance(Object anyType)
        {
        Object eventHandlerCanBeNull = TerrainEventHandler.hashtable.get(anyType);
        if (eventHandlerCanBeNull == null)
        {
            eventHandlerCanBeNull = new TerrainEventHandler();
            TerrainEventHandler.hashtable.put(anyType, eventHandlerCanBeNull);
        }
        return ((TerrainEventHandler)(Object)(eventHandlerCanBeNull));
        }
    

        public this()
        {
            this.jfields_TerrainEventHandler();
        }
    

        public virtual void addListener(TerrainEventListener terrainEventListener)
        {
        if (!(this.list.contains(terrainEventListener)))
        {
            this.list.add(terrainEventListener);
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
                TerrainEventListener terrainEventListener = ((TerrainEventListener)(Object)(this.list.get(index)));
                terrainEventListener.onTerrainEvent(((TerrainEvent)(Object)(eventObject)));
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
        TerrainEventListenerInterface terrainEventListenerInterface = ((TerrainEventListenerInterface)(Object)(eventListenerInterface));
        terrainEventListenerInterface.onTerrainEvent(((TerrainEvent)(Object)(eventObject)));
        }
    }
}

