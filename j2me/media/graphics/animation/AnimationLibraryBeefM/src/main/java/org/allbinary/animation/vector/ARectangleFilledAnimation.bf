// Generated Code Do Not Modify
namespace AllBinary
{

    public class ARectangleFilledAnimation : RectangleFilledAnimation
    {
        public int32 x;
        public int32 y;
    

        public this() : base(0, 0, BasicColorFactory.getInstance().BLACK)
        {
        
        }
    

        public override void nextFrame()
        {
        }
    

        public override void paintXY(Graphics graphics, int32 unusedX, int32 unusedY)
        {
        base.paintXY(graphics, this.x, this.y);
        }
    }
}

