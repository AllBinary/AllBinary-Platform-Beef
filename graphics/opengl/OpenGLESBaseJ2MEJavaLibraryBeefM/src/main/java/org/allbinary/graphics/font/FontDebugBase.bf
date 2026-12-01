// Generated Code Do Not Modify
namespace AllBinary
{

    public class FontDebugBase
    {
        public String SET_FONT;
        public static FontDebugBase instanceBase;

        static this()
        {
            FontDebugBase.instanceBase = new FontDebugBase();
        }

        public this()
        {
            this.jfields_FontDebugBase();
        }

        public void jfields_FontDebugBase()
        {
            this.SET_FONT = "setFont";
        }
    

        public static FontDebugBase getInstance()
        {
        return FontDebugBase.instanceBase;
        }
    

        public virtual void debugMetrics(Font currentFont, float convertedTextSize, Object displayMetrics, StringMaker stringBuffer)
        {
        }
    

        public virtual void debugDpi(int32 densityDpi, StringMaker stringBuffer)
        {
        }
    

        public virtual void debugDimension(Font currentFont, float convertedTextSize, int32 longestDimensionTotalPixels, StringMaker stringBuffer)
        {
        }
    }
}

