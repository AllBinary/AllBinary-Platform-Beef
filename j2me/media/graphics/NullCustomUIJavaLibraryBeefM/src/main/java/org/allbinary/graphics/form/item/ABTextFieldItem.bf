// Generated Code Do Not Modify
namespace AllBinary
{

    public class ABTextFieldItem : ABTextItem
    {
        public Font font;
    

        public this(Canvas canvas, Visitor visitor, String label, String value, int32 maxSize, int32 layout, String altText, Font font, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(label, layout, altText, backgroundBasicColor, foregroundBasicColor)
        {
        
        this.font = font;
        }
    

        public override String getLabel()
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public override void setLabel(String label)
        {
        }
    

        public virtual String getString()
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public virtual void setString(String string_)
        {
        }
    

        public override void setFocus(bool state)
        {
        }
    

        public virtual int32 getFontHeight()
        {
        return this.font.getHeight();
        }
    

        public virtual void setBackgroundBasicColorP(BasicColor basicColor)
        {
        }
    

        public virtual void setForegroundBasicColorP(BasicColor basicColor)
        {
        }
    }
}

