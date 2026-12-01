// Generated Code Do Not Modify
namespace AllBinary
{

    public class ABCustomGaugeItem : ABCustomItem
    {
        public static ABCustomGaugeItem NULL_GAUGE_ITEM;

        static this()
        {
            ABCustomGaugeItem.NULL_GAUGE_ITEM = new ABCustomGaugeItem(StringUtil.getInstance().EMPTY_STRING, 1, 0, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
    

        public this(String label, int32 maxValue, int32 initialValue, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(label, backgroundBasicColor, foregroundBasicColor)
        {
        
        }
    }
}

