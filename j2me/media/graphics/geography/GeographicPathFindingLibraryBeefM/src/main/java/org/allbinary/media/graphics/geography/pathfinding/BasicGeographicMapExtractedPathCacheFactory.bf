// Generated Code Do Not Modify
namespace AllBinary
{

    public class BasicGeographicMapExtractedPathCacheFactory : BaseBasicArrayListCache
    {
        public int32 maxConcurrentPaths;
        public int32 maxPaths;
        public static BasicGeographicMapExtractedPathCacheFactory instance;

        static this()
        {
            BasicGeographicMapExtractedPathCacheFactory.instance = new BasicGeographicMapExtractedPathCacheFactory();
        }
    

        public static BasicGeographicMapExtractedPathCacheFactory getInstance()
        {
        return BasicGeographicMapExtractedPathCacheFactory.instance;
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
    

        public virtual BasicArrayList getPath()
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
        list.clear();
        this.list.add(list);
        }
    }
}

