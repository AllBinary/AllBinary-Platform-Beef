// Generated Code Do Not Modify
namespace AllBinary
{

    public class ABStringComponent
    {
        public static ABStringComponent NULL_STRING_COMPONENT;

        static this()
        {
            ABStringComponent.NULL_STRING_COMPONENT = new ABStringComponent(BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
    

        public virtual BasicColor getBackgroundBasicColor()
        {
        return BasicColorFactory.getInstance().WHITE;
        }
    

        public this(BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
        {
        }
    

        public virtual BasicColor getForegroundBasicColor()
        {
        return BasicColorFactory.getInstance().WHITE;
        }
    

        public virtual void setForegroundBasicColor(BasicColor foregroundBasicColor)
        {
        }
    }
}

