// Generated Code Do Not Modify
namespace AllBinary
{

    public class NullDisplayable : Canvas
    {
        public BaseGameStatistics baseGameStatistics;
        public static NullDisplayable SINGLETON;

        static this()
        {
            NullDisplayable.SINGLETON = new NullDisplayable();
        }

        public void jfields_NullDisplayable()
        {
            this.baseGameStatistics = GameStatisticsFactory.getInstance();
        }
    

        public static NullDisplayable getInstance()
        {
        return NullDisplayable.SINGLETON;
        }
    

        public this()
        {
            this.jfields_NullDisplayable();
        }
    

        public override void paint(Graphics graphics)
        {
        this.baseGameStatistics.nextRefresh();
        }
    }
}

