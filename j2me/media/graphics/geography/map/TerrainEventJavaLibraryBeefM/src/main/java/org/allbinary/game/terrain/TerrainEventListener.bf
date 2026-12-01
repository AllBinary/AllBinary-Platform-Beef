// Generated Code Do Not Modify
namespace AllBinary
{

    public class TerrainEventListener : TerrainEventListenerInterface
    {
        public BasicArrayList list;

        public this()
        {
            this.jfields_TerrainEventListener();
        }

        public void jfields_TerrainEventListener()
        {
            this.list = new BasicArrayListD();
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onTerrainEvent(TerrainEvent terrainEvent)
        {
        this.list.clear();
        this.list.add(terrainEvent);
        }
    

        public virtual BasicArrayList getList()
        {
        return this.list;
        }
    }
}

