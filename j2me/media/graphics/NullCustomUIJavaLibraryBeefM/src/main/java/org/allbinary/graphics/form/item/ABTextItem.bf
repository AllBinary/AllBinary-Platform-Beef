// Generated Code Do Not Modify
namespace AllBinary
{

    public class ABTextItem : CustomCustomItem, ABCustomItemInterface
    {
    

        public this(String label, int32 layout, String altText, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(label, backgroundBasicColor, foregroundBasicColor)
        {
        
        }
    

        public override void keyPressed(int32 keyCode)
        {
        }
    

        public override void paintUnselected(Graphics graphics, int32 x, int32 y)
        {
        }
    

        public override ABStringComponent getLabelStringComponent()
        {
        return ABStringComponent.NULL_STRING_COMPONENT;
        }
    

        public override int32 getMinimumWidth()
        {
        return base.getMinimumWidth();
        }
    

        public override int32 getMinimumHeight()
        {
        return base.getMinimumHeight();
        }
    

        public override String getLabel()
        {
        return base.getLabel();
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        base.paintXY(graphics, x, y);
        }
    }
}

