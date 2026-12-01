// Generated Code Do Not Modify
namespace AllBinary
{

    public class BasicGameInfoFactory
    {
        public int32 currentReleaseIndex;
        public int32 currentDestroyIndex;
        public int32 total;
        public static BasicGameInfoFactory SINGLETON;

        static this()
        {
            BasicGameInfoFactory.SINGLETON = new BasicGameInfoFactory();
        }
    

        public static BasicGameInfoFactory getInstance()
        {
        return BasicGameInfoFactory.SINGLETON;
        }
    

        public this()
        {
        }
    

        public virtual void init(int32 total)
        {
        this.currentReleaseIndex = 0;
        this.currentDestroyIndex = 0;
        this.total = total;
        }
    

        public virtual bool isPeaked()
        {
        if (this.currentDestroyIndex >= this.total)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual int32 howManyLeft()
        {
        return this.total - this.currentDestroyIndex;
        }
    }
}

