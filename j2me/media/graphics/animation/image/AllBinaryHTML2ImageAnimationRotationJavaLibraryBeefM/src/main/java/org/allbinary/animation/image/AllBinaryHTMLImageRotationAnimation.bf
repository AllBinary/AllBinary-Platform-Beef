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

    public class AllBinaryHTMLImageRotationAnimation : ImageBaseRotationAnimation
    {
        public ImageRotationUtil imageRotationUtil;
        public ImageModifierUtil imageModifierUtil;
        public Image originalImage;
        public Image[] twoImages;
        public Canvas[] canvasSurfaceArray;
        public Image imageToShow;
        public int32 bufferedImageIndex;
        public AlphaBaseProcessor alphaProcessor;

        public void jfields_AllBinaryHTMLImageRotationAnimation()
        {
            this.imageRotationUtil = ImageRotationUtil.getInstance();
            this.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate();
            this.twoImages = new Image[2];
            this.canvasSurfaceArray = new Canvas[2];
            this.alphaProcessor = AlphaBaseProcessor.getInstance();
        }
    

        public this(Image originalImage, Image image, AngleInfo angleInfo, int16 totalAngle, AnimationBehavior animationBehavior) : base(image, angleInfo, totalAngle, animationBehavior)
        {
            this.jfields_AllBinaryHTMLImageRotationAnimation();
        
        this.originalImage = originalImage;
        this.imageToShow = image;
        this.twoImages[0] = image;
        this.twoImages[1] = ImageCopyUtil.getInstance().createImage(image);
        this.canvasSurfaceArray[0] = this.getCanvasSurface(this.twoImages[0]);
        this.canvasSurfaceArray[1] = this.getCanvasSurface(this.twoImages[1]);
        }
    

        public virtual Canvas getCanvasSurface(Image image)
        {
        PlaynMutableImage htmlImage = ((PlaynMutableImage)(Object)(image));
        ImageImpl canvasImage = ((ImageImpl)(Object)(htmlImage.getImage()));
        PlayN playN = PlayN.getInstance();
        HtmlGraphics htmlGraphics = ((HtmlGraphics)(Object)(playN.graphics()));
        Canvas canvas = htmlGraphics.get(((HtmlImage)(Object)(canvasImage)));
        canvas.translate(this.originalImage.getWidth() / 2, this.originalImage.getHeight() / 2);
        return canvas;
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
            this.updateImage();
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
            this.alphaProcessor = AlphaProcessor.getInstance();
            this.updateImage();
        }
        }
    

        public override void nextRotation()
        {
        base.nextRotation();
        this.updateImage();
        }
    

        public override void previousRotation()
        {
        base.previousRotation();
        this.updateImage();
        }
    

        public void updateImage()
        {
        Canvas canvasSurface = this.canvasSurfaceArray[this.bufferedImageIndex];
        canvasSurface.save();
        this.imageRotationUtil.rotateImageCanvasSurfaceClear(this.originalImage, this.twoImages[this.bufferedImageIndex], canvasSurface, this.angleInfo.getAngle() + 90);
        this.alphaProcessor.setAlpha(this.imageModifierUtil, this.originalImage, this.twoImages[this.bufferedImageIndex], this.alphaP);
        this.imageRotationUtil.drawImage(this.originalImage, this.imageToShow, canvasSurface);
        canvasSurface.restore();
        this.swap();
        }
    

        public override void setFrame(int32 index)
        {
        base.setFrame(index);
        this.updateImage();
        }
    

        public virtual void swap()
        {
        this.imageToShow = this.twoImages[this.bufferedImageIndex];
        if (this.bufferedImageIndex == 0)
        {
            this.bufferedImageIndex = 1;
        }
        else
        {
            this.bufferedImageIndex = 0;
        }
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        graphics.drawImage(this.imageToShow, x, y, this.anchor);
        }
    }
}

