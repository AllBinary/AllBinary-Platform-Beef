// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class ImageModifierUtil
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ResourceCallbackStrings resourceCallbackStrings;
        public bool[] alphaArray;

        public this()
        {
            this.jfields_ImageModifierUtil();
        }

        public void jfields_ImageModifierUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.resourceCallbackStrings = ResourceCallbackStrings.getInstance();
        }
    

        public static ImageModifierUtil getInstanceOrCreate()
        {
        return new ImageModifierUtil();
        }
    

        public virtual void setColor(Image unusedOriginalImage, Image image, int32 imageIndex, BasicColor basicColor)
        {
        }
    

        public virtual void changeColor(Image unusedOriginalImage, Image image, int32 imageIndex, BasicColor basicColor)
        {
        }
    

        public virtual void setAlpha(Image originalImage, Image image, int32 imageIndex, int32 alpha)
        {
        float alphaF = alpha;
        float alphaFloat = alphaF / 255;
        this.setAlphaF(originalImage, image, imageIndex, alphaFloat);
        }
    

        public virtual void setAlphaF(Image originalImage, Image image, int32 imageIndex, float alpha)
        {
        if (this.alphaArray[imageIndex])
        {
            this.alphaArray[imageIndex] = false;
            this.setAlpha2(originalImage, image, imageIndex, alpha);
        }
        }
    

        public virtual void setAlpha2(Image originalImage, Image image, int32 imageIndex, float alpha)
        {
        PlaynImage htmlImage = ((PlaynImage)(Object)(image));
        CanvasImage canvasImage = ((CanvasImage)(Object)(htmlImage.getImage()));
        Image originalPlaynImage = ((Image)(Object)((((PlaynImage)(Object)(originalImage))).getImage()));
        Canvas canvas = canvasImage.canvas();
        canvas.clear();
        canvas.setAlpha(alpha);
        canvas.drawImage(originalPlaynImage, 0, 0);
        }
    

        public virtual void setAlpha3(Image image, float alpha)
        {
        float alphaF = alpha;
        float alphaFloat = alphaF / 255;
        PlaynImage htmlImage = ((PlaynImage)(Object)(image));
        CanvasImage canvasImage = ((CanvasImage)(Object)(htmlImage.getImage()));
        Canvas canvas = canvasImage.canvas();
        canvas.setAlpha(alphaFloat);
        }
    

        public virtual Image[] getImageArray(Image[] originalImageArray)
        {
        int32 size = ((int32)originalImageArray.Count);
        this.alphaArray = new bool[size];
        Image[] imageArray = new Image[size];
        for (int32 index = 0; index < size; index++)
        {
            imageArray[index] = originalImageArray[index];
            this.handleImage(imageArray, index, originalImageArray[index]);
        }
        return imageArray;
        }
    

        public virtual void handleImage(Image[] imageArray, int32 index, Image image)
        {
        Image image3 = ((Image)(Object)((((PlaynImage)(Object)(image))).getImage()));
        if (image3 != null)
        {
            if ((image3.isReady() || ((image3.width() + image3.height()) <= 0)) || (JR.sameString(image.getName(), this.resourceCallbackStrings.FROM_DATA)))
            {
                this.copy(imageArray, index, image, image3);
            }
            else
            {
                Callback callback = new ImageModifierUtil_jAnon1(this, image, imageArray, index, image3);
                image3.addCallback(callback);
            }
        }
        else
        {
            this.logUtil.putF(JR.cat(JR.str(this.resourceCallbackStrings.NULL), JR.str(image.isMutable())), this, this.resourceCallbackStrings.HANDLE_IMAGE);
        }
        }
    

        public virtual void copy(Image[] imageArray, int32 index, Image image, Image image3)
        {
        {
            Image image2 = Image.createImageWH(image3.width(), image3.height());
            Graphics graphics = image2.getGraphics();
            graphics.drawImage(image, 0, 0, Anchor.TOP_LEFT);
            imageArray[index] = image2;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.putF(JR.cat(JR.str(this.commonStrings.EXCEPTION_LABEL), JR.str(this.resourceCallbackStrings.DONE)), this, this.resourceCallbackStrings.HANDLE_IMAGE);
        }
        }
    

        public virtual void reset()
        {
        int32 size = ((int32)this.alphaArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            this.alphaArray[index] = true;
        }
        }
    }

    public class ImageModifierUtil_jAnon1 : Callback
    {
        public ImageModifierUtil jouter;
        public Image jc_image;
        public Image[] jc_imageArray;
        public int32 jc_index;
        public Image jc_image3;

        public this(ImageModifierUtil jouter, Image jc_image, Image[] jc_imageArray, int32 jc_index, Image jc_image3) : base()
        {
            this.jouter = jouter;
            this.jc_image = jc_image;
            this.jc_imageArray = jc_imageArray;
            this.jc_index = jc_index;
            this.jc_image3 = jc_image3;
        }

        public void onSuccess(Object resource)
        {
                        LogUtil logUtil = LogUtil.getInstance();
                        logUtil.putF(JR.cat(JR.str(this.jouter.resourceCallbackStrings.DONE), JR.str(this.jc_image.getName())), this, this.jouter.resourceCallbackStrings.HANDLE_IMAGE);
                        this.jouter.copy(this.jc_imageArray, this.jc_index, this.jc_image, this.jc_image3);
        }

        public void onFailure(JThrowable e)
        {
                        LogUtil logUtil = LogUtil.getInstance();
                        logUtil.putF(JR.toString(new StringMaker().append_(this.jouter.commonStrings.EXCEPTION_LABEL).append_(this.jouter.resourceCallbackStrings.ERROR).append_(this.jc_image.getName())), this, this.jouter.resourceCallbackStrings.HANDLE_IMAGE);
        }
    }
}

