// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//   
namespace AllBinary
{

    public class ImageUtil
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public CommonSeps commonSeps;
        public String IIOIMAGE_POOL_NAME;
        public String CREATE_BUFFERED_IMAGE;
        public static ImageUtil instance;

        static this()
        {
            ImageUtil.instance = new ImageUtil();
        }

        public void jfields_ImageUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.IIOIMAGE_POOL_NAME = "IIOIMAGE_POOL_NAME";
            this.CREATE_BUFFERED_IMAGE = "createBufferedImage";
        }
    

        public static ImageUtil getInstance()
        {
        return ImageUtil.instance;
        }
    

        public this()
        {
            this.jfields_ImageUtil();
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        }
    

        public virtual Image create(int32 width, int32 height)
        {
        EclipseDisplay display = BareMain.shell.getDisplay();
        return new Image(display, width, height);
        }
    

        public virtual Image[] createBufferedImage(Image[] bufferedImageArray, int32 percent, bool scale)
        {
        int32 size = ((int32)bufferedImageArray.Count);
        Image[] scaledBufferedImageArray = new Image[size];
        Image bufferedImage = null;
        ImageData imageData = null;
        for (int32 index = 0; index < size; index++)
        {
            bufferedImage = bufferedImageArray[index];
            imageData = bufferedImage.getImageData();
            int32 newWidth = ((imageData.width * percent) / 100);
            int32 newHeight = ((imageData.height * percent) / 100);
            scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
        }
    

        public virtual Image[] createBufferedImage2(Image[] bufferedImageArray, float percent, bool scale)
        {
        int32 size = ((int32)bufferedImageArray.Count);
        Image[] scaledBufferedImageArray = new Image[size];
        Image bufferedImage = null;
        ImageData imageData = null;
        for (int32 index = 0; index < size; index++)
        {
            bufferedImage = bufferedImageArray[index];
            imageData = bufferedImage.getImageData();
            int32 newWidth = JR.d2i((imageData.width * percent));
            int32 newHeight = JR.d2i((imageData.height * percent));
            scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
        }
    

        public virtual Image[] createBufferedImage3(Image[] bufferedImageArray, int32 width, int32 height, bool scale)
        {
        int32 size = ((int32)bufferedImageArray.Count);
        Image[] scaledBufferedImageArray = new Image[size];
        for (int32 index = 0; index < size; index++)
        {
            scaledBufferedImageArray[index] = this.createBufferedImage5(bufferedImageArray[index], width, height, scale);
        }
        return scaledBufferedImageArray;
        }
    

        public virtual Image createBufferedImage4(Image bufferedImage, int32 newWidth, int32 newHeight)
        {
        return this.createBufferedImage5(bufferedImage, newWidth, newHeight, true);
        }
    

        public virtual Image createBufferedImage5(Image bufferedImage, int32 newWidth, int32 newHeight, bool scale)
        {
        return this.createBufferedImage6(bufferedImage, newWidth, newHeight, scale, false);
        }
    

        public virtual Image createBufferedImage6(Image bufferedImage, int32 newWidth, int32 newHeight, bool scale, bool allowTranslate)
        {
        ImageData imageData = bufferedImage.getImageData();
        float width = imageData.width;
        float height = imageData.height;
        float d_newWidth = newWidth;
        float d_newHeight = newHeight;
        float widthRatio = d_newWidth / width;
        float heightRatio = d_newHeight / height;
        float ratioX = 1.0f;
        float ratioY = 1.0f;
        if (scale)
        {
            ratioX = widthRatio;
            ratioY = heightRatio;
        }
        this.logUtil.putF(JR.toString(new StringMaker().appendfloat(width).append_(this.commonSeps.FORWARD_SLASH).appendfloat(height).append_(this.commonSeps.COLON).appendint(newWidth).append_(this.commonSeps.FORWARD_SLASH).appendint(newHeight).append_(this.commonSeps.COLON).appendfloat(widthRatio).append_(this.commonSeps.FORWARD_SLASH).appendfloat(heightRatio)), this, this.CREATE_BUFFERED_IMAGE);
        float dx = 0;
        float dy = 0;
        if ((!(scale)) && allowTranslate)
        {
            dx = (newWidth - width) / 2;
            dy = (newHeight - height) / 2;
            this.logUtil.putF(JR.toString(new StringMaker().append_("Translate dx: ").appendfloat(dx).append_(" dy: ").appendfloat(dy)), this, this.CREATE_BUFFERED_IMAGE);
        }
        Image newBufferedImage = new Image(BareMain.shell.getDisplay(), newWidth, newHeight);
        GC gc = new GC(newBufferedImage);
        Transform affineTransform = new Transform(gc.getDevice());
        affineTransform.scale(ratioX, ratioY);
        affineTransform.translate(dx, dy);
        gc.setTransform(affineTransform);
        gc.setAntialias(SWT.ON);
        gc.setInterpolation(SWT.HIGH);
        gc.drawImage(bufferedImage, 0, 0, bufferedImage.getBounds().width, bufferedImage.getBounds().height, 0, 0, newWidth, newHeight);
        gc.dispose();
        return newBufferedImage;
        }
    

        public virtual Canvas drawTransformedImage(Image image, Composite parent, int32 dx, int32 dy, int32 width, int32 height)
        {
        Canvas imageCanvas = new Canvas(parent, SWT.NONE);
        imageCanvas.addPaintListener(new ImageUtil_jAnon1(this, dx, dy, image, width, height));
        return imageCanvas;
        }
    

        public virtual String toString(Image bufferedImage)
        {
        CommonLabels commonLabels = CommonLabels.getInstance();
        StringMaker stringBuffer = new StringMaker();
        ImageData imageData = bufferedImage.getImageData();
        stringBuffer.append_(" org.eclipse.swt.graphics.Image: ");
        stringBuffer.append_(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(imageData.width);
        stringBuffer.append_(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(imageData.height);
        stringBuffer.append_(" Type: ");
        stringBuffer.appendint(((int32)(imageData.type)));
        return JR.toString(stringBuffer);
        }
    }

    public class ImageUtil_jAnon1 : PaintListener
    {
        public ImageUtil jouter;
        public int32 jc_dx;
        public int32 jc_dy;
        public Image jc_image;
        public int32 jc_width;
        public int32 jc_height;

        public this(ImageUtil jouter, int32 jc_dx, int32 jc_dy, Image jc_image, int32 jc_width, int32 jc_height)
        {
            this.jouter = jouter;
            this.jc_dx = jc_dx;
            this.jc_dy = jc_dy;
            this.jc_image = jc_image;
            this.jc_width = jc_width;
            this.jc_height = jc_height;
        }

        public void paintControl(PaintEvent event)
        {
                GC gc = event.gc;
                Transform affineTransform = new Transform(gc.getDevice());
                affineTransform.translate(this.jc_dx, this.jc_dy);
                gc.setAntialias(SWT.ON);
                gc.setInterpolation(SWT.HIGH);
                gc.drawImage(this.jc_image, 0, 0, this.jc_image.getBounds().width, this.jc_image.getBounds().height, 0, 0, this.jc_width, this.jc_height);
        }
    }
}

