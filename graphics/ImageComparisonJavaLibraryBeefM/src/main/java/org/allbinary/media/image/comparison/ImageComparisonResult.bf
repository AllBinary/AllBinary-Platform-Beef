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

    public class ImageComparisonResult
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public BufferedImage[] bufferedImages;
        public String name;
        public bool isSameHeight;
        public bool isSameWidth;
        public int32 imageHeight;
        public int32 imageWidth;
        public BasicArrayList nonMatchingPixelVector;
        public Object frameOne;
        public Object frameTwo;
        public int32 pixelsThatMatch;
        public int32 pixelsIgnored;
        public int32 tolerance;
        public float matchingPercent;

        public void jfields_ImageComparisonResult()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.bufferedImages = new BufferedImage[2];
            this.matchingPercent = -1;
        }
    

        public this(String name, BufferedImage bufferedImage, BufferedImage bufferedImage2, Object frameOne, Object frameTwo, int32 tolerance)
        {
            this.jfields_ImageComparisonResult();
        this.name = name;
        this.nonMatchingPixelVector = new BasicArrayListD();
        this.bufferedImages[0] = bufferedImage;
        this.bufferedImages[1] = bufferedImage2;
        this.frameOne = frameOne;
        this.frameTwo = frameTwo;
        this.setTolerance(0);
        int32 imageHeight = bufferedImage.getHeight();
        int32 imageWidth = bufferedImage.getWidth();
        if (bufferedImage.getHeight() != bufferedImage2.getHeight())
        {
            this.isSameHeight = false;
            if (imageHeight > bufferedImage2.getHeight())
            {
                imageHeight = bufferedImage2.getHeight();
            }
        }
        else
        {
            this.isSameHeight = true;
        }
        if (bufferedImage.getWidth() != bufferedImage2.getWidth())
        {
            this.isSameWidth = false;
            if (imageWidth > bufferedImage2.getWidth())
            {
                imageWidth = bufferedImage2.getWidth();
            }
        }
        else
        {
            this.isSameWidth = true;
        }
        this.imageWidth = imageWidth;
        this.imageHeight = imageHeight;
        if ((!(this.isSameWidth)) || (!(this.isSameHeight)))
        {
            ImageUtil imageUtil = ImageUtil.getInstance();
            this.logUtil.putF("Images were not the same size? Most likely a resolution change.", this, this.commonStrings.CONSTRUCTOR);
            this.logUtil.putF(JR.cat("1: ", JR.str(imageUtil.toString(bufferedImage))), this, this.commonStrings.CONSTRUCTOR);
            this.logUtil.putF(JR.cat("2: ", JR.str(imageUtil.toString(bufferedImage2))), this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public virtual float getMatchingPercent()
        {
        if (this.matchingPercent == (-1))
        {
            this.matchingPercent = (((float)(this.pixelsThatMatch))) / (this.imageWidth * this.imageHeight);
        }
        return this.matchingPercent;
        }
    

        public virtual void add(PixelDelta pixel)
        {
        this.nonMatchingPixelVector.add(pixel);
        }
    

        public virtual BasicArrayList getNonMatchingPixelVector()
        {
        return this.nonMatchingPixelVector;
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_("ImageComparisonInfo: ").append_(this.name).append_(" Number Of Matching Pixels: ").appendint(this.pixelsThatMatch).append_("\nNumber Of Non-Matching Pixels: ").appendint(this.getNonMatchingPixelVector().size()).append_("\nNumber Of Pixels Ignored: ").appendint(this.pixelsIgnored).append_("\nMatching Percentage: ").appendfloat(this.getMatchingPercent()));
        }
    

        public virtual BufferedImage[] getBufferedImages()
        {
        return this.bufferedImages;
        }
    

        public virtual int32 getTolerance()
        {
        return this.tolerance;
        }
    

        public void setTolerance(int32 tolerance)
        {
        this.tolerance = tolerance;
        }
    

        public virtual Object getFrameOne()
        {
        return this.frameOne;
        }
    

        public virtual Object getFrameTwo()
        {
        return this.frameTwo;
        }
    }
}

