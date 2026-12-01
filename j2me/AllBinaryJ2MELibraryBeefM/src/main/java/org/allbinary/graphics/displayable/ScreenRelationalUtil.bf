// Generated Code Do Not Modify
namespace AllBinary
{

    public class ScreenRelationalUtil
    {
        public static ScreenRelationalUtil instance;

        static this()
        {
            ScreenRelationalUtil.instance = new ScreenRelationalUtil();
        }

        public this()
        {
        }
    

        public static ScreenRelationalUtil getInstance()
        {
        return ScreenRelationalUtil.instance;
        }
    

        public virtual float getScaleImage(Image image)
        {
        return this.getScaleWH(image.getWidth(), image.getHeight());
        }
    

        public virtual float getScaleWH(int32 aWidth, int32 aHeight)
        {
        return this.getScaleWHA(aWidth, aHeight, 20);
        }
    

        public virtual float getScaleWHA(int32 aWidth, int32 aHeight, int32 add)
        {
        DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
        int32[] last = displayInfoSingleton.getLast();
        float width = ((float)(last[displayInfoSingleton.WIDTH]));
        float height = ((float)(last[displayInfoSingleton.HEIGHT]));
        float largestSize = width;
        if (largestSize < height)
        {
            largestSize = height;
        }
        float scale = (largestSize) / aWidth;
        return scale;
        }
    

        public virtual int32 getScaledHeight(int32 aWidth, int32 aHeight)
        {
        return JR.d2i((this.getScaleWH(aWidth, aHeight) * aHeight));
        }
    

        public virtual int32 getScaledHeightAdd(int32 aWidth, int32 aHeight, int32 add)
        {
        return JR.d2i((this.getScaleWHA(aWidth, aHeight, add) * aHeight));
        }
    }
}

