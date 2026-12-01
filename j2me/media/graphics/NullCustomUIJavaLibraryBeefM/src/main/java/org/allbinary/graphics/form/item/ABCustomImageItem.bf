// Generated Code Do Not Modify
namespace AllBinary
{

    public class ABCustomImageItem : ABCustomItem
    {
        public int32 yOffset;

        public void jfields_ABCustomImageItem()
        {
            this.yOffset = 0;
        }
    

        public this(String label, Image image, int32 layout, String altText, BasicColor basicColor, int32 yOffset) : base(label, basicColor, basicColor)
        {
            this.jfields_ABCustomImageItem();
        
        }
    

        public override Image getImage()
        {
        return NullImage.NULL_IMAGE;
        }
    }
}

