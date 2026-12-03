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
        public HTMLPlaynUtil playnUtil;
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
            this.playnUtil = HTMLPlaynUtil.getInstance();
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
        ImageImpl canvasImage = ((ImageImpl)(Object)(htmlImage.getImage()));
        CoreImage originalPlaynImage = ((CoreImage)(Object)((((PlaynImage)(Object)(originalImage))).getImage()));
        Canvas canvas = this.playnUtil.getCanvas(canvasImage);
        canvas.clear();
        canvas.setAlpha(alpha);
        canvas.draw(originalPlaynImage, 0, 0);
        }
    

        public virtual void setAlpha3(Image image, float alpha)
        {
        float alphaF = alpha;
        float alphaFloat = alphaF / 255;
        PlaynImage htmlImage = ((PlaynImage)(Object)(image));
        ImageImpl canvasImage = ((ImageImpl)(Object)(htmlImage.getImage()));
        Canvas canvas = this.playnUtil.getCanvas(canvasImage);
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
        CoreImage image3 = ((CoreImage)(Object)((((PlaynImage)(Object)(image))).getImage()));
        if (image3 != null)
        {
            if ((image3.isReady() || ((image3.width() + image3.height()) <= 0)) || (JR.sameString(image.getName(), this.resourceCallbackStrings.FROM_DATA)))
            {
                this.copy(imageArray, index, image, image3);
            }
            else
            {
                Callback callback = new ImageCopyCallback(this, imageArray, index, image, image3);
                image3.addCallback(callback);
            }
        }
        else
        {
            this.logUtil.putF(JR.cat(JR.str(this.resourceCallbackStrings.NULL), JR.str(image.isMutable())), this, this.resourceCallbackStrings.HANDLE_IMAGE);
        }
        }
    

        public virtual void copy(Image[] imageArray, int32 index, Image image, CoreImage image3)
        {
        {
            Image image2 = Image.createImageWH(((int32)(image3.width())), ((int32)(image3.height())));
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

    public class ImageCopyCallback : Callback
    {
        public ImageModifierUtil imageModifierUtil;
        public Image[] imageArray;
        public int32 index;
        public Image image;
        public CoreImage image3;
        

        public this(ImageModifierUtil imageModifierUtil, Image[] imageArray, int32 index, Image image, CoreImage image3)
        {
            this.imageModifierUtil = imageModifierUtil;
            this.imageArray = imageArray;
            this.index = index;
            this.image = image;
            this.image3 = image3;
        }
        

        public virtual void onSuccess(Object resource)
        {
            LogUtil logUtil = LogUtil.getInstance();
            ResourceCallbackStrings resourceCallbackStrings = this.imageModifierUtil.resourceCallbackStrings;
            logUtil.putF(JR.cat(JR.str(resourceCallbackStrings.DONE), JR.str(this.image.getName())), this, resourceCallbackStrings.HANDLE_IMAGE);
            this.imageModifierUtil.copy(this.imageArray, this.index, this.image, this.image3);
        }
        

        public virtual void onFailure(JThrowable e)
        {
            LogUtil logUtil = LogUtil.getInstance();
            ResourceCallbackStrings resourceCallbackStrings = this.imageModifierUtil.resourceCallbackStrings;
            logUtil.put(JR.toString(new StringMaker().append_(this.imageModifierUtil.commonStrings.EXCEPTION_LABEL).append_(resourceCallbackStrings.ERROR).append_(this.image.getName())), this, resourceCallbackStrings.HANDLE_IMAGE, e);
        }
    }
}

