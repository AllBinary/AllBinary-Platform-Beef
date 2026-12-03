// Generated Code Do Not Modify
namespace AllBinary
{

    public class LayerManager
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ABSystemWrapper systemWrapper;
        public TsUtil tsUtil;
        public LayerManagerLoggingBase layerManagerLogging;
        public BasicArrayList list;
        public SynchObject anyType;

        public void jfields_LayerManager()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.systemWrapper = ABSystemWrapper.getInstance();
            this.tsUtil = TsUtil.getInstance();
            this.list = new BasicArrayListD();
            this.anyType = new SynchObject();
        }
    

        public this(LayerManagerLoggingBase layerManagerLogging)
        {
            this.jfields_LayerManager();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.layerManagerLogging = layerManagerLogging;
        }
    

        public virtual bool contains(AllBinaryLayer layerInterface)
        {
        return this.list.contains(layerInterface);
        }
    

        public virtual void update(AllBinaryLayer layerInterface)
        {
        bool had = this.list.remove(layerInterface);
        if (had)
        {
            AllBinaryLayer nextLayerInterface = null;
            int32 size = this.list.size();
            for (int32 index = 0; index < size; index++)
            {
                nextLayerInterface = ((AllBinaryLayer)(Object)(this.list.get(index)));
                if (layerInterface.getZP() > nextLayerInterface.getZP())
                {
                    this.list.addAt(index, layerInterface);
                    return;
                }
            }
            this.list.add(layerInterface);
        }
        }
    

        public virtual void insert(AllBinaryLayer layerInterface)
        {
        AllBinaryLayer nextLayerInterface = null;
        int32 size = this.list.size();
        for (int32 index = 0; index < size; index++)
        {
            nextLayerInterface = ((AllBinaryLayer)(Object)(this.list.get(index)));
            if (layerInterface.getZP() > nextLayerInterface.getZP())
            {
                this.appendAt(layerInterface, index);
                return;
            }
        }
        this.append_(layerInterface);
        }
    

        public virtual void append_(AllBinaryLayer layerInterface)
        {
        this.layerManagerLogging.append_(layerInterface);
        this.list.add(layerInterface);
        }
    

        public virtual void appendAt(AllBinaryLayer layerInterface, int32 index)
        {
        this.layerManagerLogging.appendAt(layerInterface, index);
        this.list.addAt(index, layerInterface);
        }
    

        public virtual void remove(AllBinaryLayer layerInterface)
        {
        {
            this.layerManagerLogging.remove(layerInterface);
            bool result = this.list.remove(layerInterface);
            this.layerManagerLogging.removeResult(this, layerInterface, result);
        }
        }
    

        public virtual Layer getLayerAt(int32 index)
        {
        return ((Layer)(Object)(this.list.objectArray[index]));
        }
    

        public virtual int32 getSize()
        {
        return this.list.size();
        }
    

        public virtual void cleanup()
        {
        {
            this.list.clear();
            this.layerManagerLogging.clear();
            this.tsUtil.gc();
            this.tsUtil.gc();
        }
        }
    

        public virtual void paint(Graphics g, int32 x, int32 y)
        {
        {
            Layer comp = null;
            for (int32 index = this.list.size(); (--index) >= 0; )
            {
                comp = ((Layer)(Object)(this.list.objectArray[index]));
                if ((comp != null) && comp.isVisible())
                {
                    comp.paint(g);
                }
            }
        }
        }
    }
}

