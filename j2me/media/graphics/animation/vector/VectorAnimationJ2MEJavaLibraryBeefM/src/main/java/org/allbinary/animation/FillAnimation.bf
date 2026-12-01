// Generated Code Do Not Modify
namespace AllBinary
{

    public class FillAnimation : IndexedAnimation
    {
        public int32[] pixelBuffer;
        public int32 width;
        public int32 height;
    

        public this(int32[] pixelBuffer, int32 width, int32 height, AnimationBehavior animationBehavior) : base(animationBehavior)
        {
        
        this.width = 100;
        this.height = 100;
        this.pixelBuffer = pixelBuffer;
        }
    

        public override void setBasicColorP(BasicColor basicColor)
        {
        bool changed = false;
        if ((this.getBasicColorP() == null) || (this.getBasicColorP().intValue() != basicColor.intValue()))
        {
            changed = true;
        }
        base.setBasicColorP(basicColor);
        if (changed)
        {
            this.updateModifiers();
        }
        }
    

        public override void changeBasicColor(BasicColor basicColor)
        {
        bool changed = false;
        if ((this.getChangeBasicColor() == null) || (this.getChangeBasicColor().intValue() != basicColor.intValue()))
        {
            changed = true;
        }
        base.changeBasicColor(basicColor);
        if (changed)
        {
            this.updateModifiers();
        }
        }
    

        public override void setAlpha(int32 alpha)
        {
        bool changed = false;
        if (this.alphaP != alpha)
        {
            changed = true;
        }
        base.setAlpha(alpha);
        if (changed)
        {
            this.updateModifiers();
        }
        }
    

        public override void setScale(float scaleX, float scaleY)
        {
        }
    

        public override void setMaxScale(float maxScaleX, float maxScaleY)
        {
        }
    

        public void updateModifiers()
        {
        }
    

        public virtual void paint(Graphics g)
        {
        g.drawRGB(this.pixelBuffer, 0, this.width, 0, 0, this.width, this.height, true);
        }
    }
}

