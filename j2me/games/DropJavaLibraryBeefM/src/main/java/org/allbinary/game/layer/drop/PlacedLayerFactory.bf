// Generated Code Do Not Modify
namespace AllBinary
{

    public class PlacedLayerFactory
    {
        public BasicArrayList list;
        public BasicArrayListUtil basicArrayListUtil;
        public static PlacedLayerFactory instance;

        static this()
        {
            PlacedLayerFactory.instance = new PlacedLayerFactory();
        }

        public void jfields_PlacedLayerFactory()
        {
            this.list = new BasicArrayListD();
            this.basicArrayListUtil = BasicArrayListUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_PlacedLayerFactory();
        }
    

        public virtual void clear()
        {
        this.list.clear();
        }
    

        public static PlacedLayerFactory getInstance()
        {
        return PlacedLayerFactory.instance;
        }
    

        public virtual int32 getSize()
        {
        return this.list.size();
        }
    

        public virtual AllBinaryLayerFactoryInterface getRandomInstance()
        {
        return ((AllBinaryLayerFactoryInterface)(Object)(this.basicArrayListUtil.getRandom(this.list)));
        }
    

        public virtual void add(AllBinaryLayerFactoryInterface layerInterfaceFactoryInterface)
        {
        this.list.add(layerInterfaceFactoryInterface);
        }
    }
}

