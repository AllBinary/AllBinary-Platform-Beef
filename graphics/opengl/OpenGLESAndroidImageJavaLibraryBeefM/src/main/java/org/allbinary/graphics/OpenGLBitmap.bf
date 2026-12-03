// Generated Code Do Not Modify
namespace AllBinary
{

    public class OpenGLBitmap : PlatformBitmapBase
    {
        public Bitmap bitmap;
    

        public this(Object bitmap)
        {
        this.bitmap = ((Bitmap)(Object)(bitmap));
        }
    

        public virtual void getPixels(int32[] pixels, int32 offset, int32 stride, int32 x, int32 y, int32 width, int32 height)
        {
        this.bitmap.getPixels(pixels, offset, stride, x, y, width, height);
        }
    

        public virtual void setPixels(int32[] pixels, int32 offset, int32 stride, int32 x, int32 y, int32 width, int32 height)
        {
        this.bitmap.setPixels(pixels, offset, stride, x, y, width, height);
        }
    

        public override int32 getWidth()
        {
        return this.bitmap.getWidth();
        }
    

        public override int32 getHeight()
        {
        return this.bitmap.getHeight();
        }
    

        public virtual void recycle()
        {
        this.bitmap.recycle();
        }
    }
}

