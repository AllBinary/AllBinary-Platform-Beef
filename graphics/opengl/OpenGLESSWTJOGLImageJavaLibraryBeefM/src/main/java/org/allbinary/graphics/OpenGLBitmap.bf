// Generated Code Do Not Modify
namespace AllBinary
{

    public class OpenGLBitmap : PlatformBitmapBase
    {
        public Image image;
    

        public this(Object bitmap)
        {
        this.image = ((Image)(Object)(bitmap));
        }
    

        public override Image getImage()
        {
        return this.image;
        }
    

        public virtual int32 getDepth()
        {
        if (this.image.isMutable())
        {
            SwtMutableImage mutableImage = ((SwtMutableImage)(Object)(this.image));
            return mutableImage.getDepth();
        }
        else
        {
            SwtImmutableImage immutableImage = ((SwtImmutableImage)(Object)(this.image));
            return immutableImage.getDepth();
        }
        }
    

        public virtual void getPixels(int32[] pixels, int32 offset, int32 stride, int32 x, int32 y, int32 width, int32 height)
        {
        if (this.image.isMutable())
        {
            SwtMutableImage mutableImage = ((SwtMutableImage)(Object)(this.image));
            mutableImage.getRGB(pixels, offset, stride, x, y, width, height);
        }
        else
        {
            SwtImmutableImage immutableImage = ((SwtImmutableImage)(Object)(this.image));
            immutableImage.getRGB(pixels, offset, stride, x, y, width, height);
        }
        }
    

        public virtual void setPixels(int32[] pixels, int32 offset, int32 stride, int32 x, int32 y, int32 width, int32 height)
        {
        this.image.setRGB2(pixels, offset, height, x, y, width, height);
        }
    

        public override int32 getWidth()
        {
        return this.image.getWidth();
        }
    

        public override int32 getHeight()
        {
        return this.image.getHeight();
        }
    

        public virtual void recycle()
        {
        DisposalUtil.getInstance().disposeImage(this.image);
        }
    }
}

