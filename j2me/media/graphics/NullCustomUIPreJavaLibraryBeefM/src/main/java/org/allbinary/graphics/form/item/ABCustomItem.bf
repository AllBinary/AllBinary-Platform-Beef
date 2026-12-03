// Generated Code Do Not Modify
namespace AllBinary
{

    public class ABCustomItem
    {
        public static Object NULL_CUSTOM_ITEM;

        static this()
        {
            ABCustomItem.NULL_CUSTOM_ITEM = NullUtil.getInstance().NULL_OBJECT;
        }
    

        public static ABCustomItem getNullInstance()
        {
        if (JR.same(ABCustomItem.NULL_CUSTOM_ITEM, NullUtil.getInstance().NULL_OBJECT))
        {
            ABCustomItem.NULL_CUSTOM_ITEM = new ABCustomItem(StringUtil.getInstance().EMPTY_STRING, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return ((ABCustomItem)(Object)(ABCustomItem.NULL_CUSTOM_ITEM));
        }
    

        public this(String label, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
        {
        }
    

        public virtual void setOwner(Screen owner)
        {
        }
    

        public virtual void paintXY(Graphics graphics, int32 x, int32 y)
        {
        }
    

        public virtual void paintUnselected(Graphics graphics, int32 x, int32 y)
        {
        }
    

        public virtual bool isFocusable()
        {
        return false;
        }
    

        public virtual String getLabel()
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public virtual void setLabel(String label)
        {
        }
    

        public virtual int32 getHeight()
        {
        return 0;
        }
    

        public virtual void setHeight(int32 height)
        {
        }
    

        public virtual float getValue()
        {
        return 0.0f;
        }
    

        public virtual void setValue(float value)
        {
        }
    

        public virtual int32 getMinimumWidth()
        {
        return 0;
        }
    

        public virtual int32 getMinimumHeight()
        {
        return 0;
        }
    

        public virtual void preMeasurement(Graphics graphics)
        {
        }
    }
}

