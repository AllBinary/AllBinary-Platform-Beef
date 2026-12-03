// Generated Code Do Not Modify
namespace AllBinary
{

    public class BasicGeographicMapExtractedPathsCacheFactory : BaseBasicArrayListCache
    {
        public int32 maxConcurrentPaths;
        public int32 maxPaths;
        public static BasicGeographicMapExtractedPathsCacheFactory instance;

        static this()
        {
            BasicGeographicMapExtractedPathsCacheFactory.instance = new BasicGeographicMapExtractedPathsCacheFactory();
        }
    

        public static BasicGeographicMapExtractedPathsCacheFactory getInstance()
        {
        return BasicGeographicMapExtractedPathsCacheFactory.instance;
        }
    

        public this()
        {
        }
    

        public virtual void init(int32 maxConcurrentPaths, int32 maxPaths)
        {
        if (maxConcurrentPaths != this.maxConcurrentPaths)
        {
            for (int32 index = maxConcurrentPaths; index >= this.maxConcurrentPaths; index--)
            {
                this.list.add(new BasicArrayListS(maxPaths));
            }
            this.maxConcurrentPaths = maxConcurrentPaths;
        }
        this.maxPaths = maxPaths;
        }
    

        public virtual BasicArrayList getPaths()
        {
        if (this.list.size() > 0)
        {
            return ((BasicArrayList)(Object)(this.list.removeAt(0)));
        }
        else
        {
            return new BasicArrayListS(this.maxPaths);
        }
        }
    

        public virtual void release(BasicArrayList list)
        {
        for (int32 index = list.size() - 1; index >= 0; index--)
        {
            BasicGeographicMapExtractedPathCacheFactory.getInstance().release(((BasicArrayList)(Object)(list.get(index))));
        }
        list.clear();
        this.list.add(list);
        }
    }
}

