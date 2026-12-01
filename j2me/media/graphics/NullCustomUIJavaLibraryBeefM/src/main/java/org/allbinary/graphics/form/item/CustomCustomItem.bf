// Generated Code Do Not Modify
namespace AllBinary
{

    public class CustomCustomItem : ABCustomItem, UpdateMyFontInterface
    {
        public MyFontProcessor updateMyFontProcessor;
        public MyFontProcessor myFontProcessor;

        public void jfields_CustomCustomItem()
        {
            this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
            this.myFontProcessor = this.updateMyFontProcessor;
        }
    

        public this(String label, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(label, backgroundBasicColor, foregroundBasicColor)
        {
            this.jfields_CustomCustomItem();
        
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        }
    }
}

