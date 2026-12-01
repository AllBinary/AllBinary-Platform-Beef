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

    public class ImageComparisonSearch
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public bool isSameHeight;
        public bool isSameWidth;
        public int32 pixelsThatMatch;
        public int32 pixelsIgnored;
        public int32 imageHeight;
        public int32 imageWidth;
        public int32 tolerance;
        public BasicArrayList nonMatchingPixelVector;
        public BufferedImage[] bufferedImages;
        public float matchingPercent;

        public void jfields_ImageComparisonSearch()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.matchingPercent = -1;
        }
    

        public this(BufferedImage bufferedImage, BufferedImage bufferedImage2, int32 tolerance)
        {
            this.jfields_ImageComparisonSearch();
        this.nonMatchingPixelVector = new BasicArrayListD();
        this.setBufferedImages(new BufferedImage[2]);
        this.getBufferedImages()[0] = bufferedImage;
        this.getBufferedImages()[1] = bufferedImage2;
        this.imageHeight = bufferedImage.getHeight();
        this.imageWidth = bufferedImage.getWidth();
        if (bufferedImage.getHeight() != bufferedImage2.getHeight())
        {
            this.isSameHeight = false;
            if (this.imageHeight > bufferedImage2.getHeight())
            {
                this.imageHeight = bufferedImage2.getHeight();
            }
        }
        else
        {
            this.isSameHeight = true;
        }
        if (bufferedImage.getWidth() != bufferedImage2.getWidth())
        {
            this.isSameWidth = false;
            if (this.imageWidth > bufferedImage2.getWidth())
            {
                this.imageWidth = bufferedImage2.getWidth();
            }
        }
        else
        {
            this.isSameWidth = true;
        }
        if ((!(this.isSameWidth)) || (!(this.isSameHeight)))
        {
            ImageUtil imageUtil = ImageUtil.getInstance();
            this.logUtil.putF("Images were not the same size? Most likely a resolution change.", this, this.commonStrings.CONSTRUCTOR);
            this.logUtil.putF(JR.cat("1: ", JR.str(imageUtil.toString(bufferedImage))), this, this.commonStrings.CONSTRUCTOR);
            this.logUtil.putF(JR.cat("2: ", JR.str(imageUtil.toString(bufferedImage2))), this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public float getMatchingPercent()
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
        return JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat("ImageComparisonInfo: ", " Number Of Matching Pixels: "), JR.str(this.pixelsThatMatch)), "\nNumber Of Non-Matching Pixels: "), JR.str(this.getNonMatchingPixelVector().size())), "\nNumber Of Pixels Ignored: "), JR.str(this.pixelsIgnored)), "\nMatching Percentage: "), JR.str(this.getMatchingPercent()));
        }
    

        public virtual BufferedImage[] getBufferedImages()
        {
        return this.bufferedImages;
        }
    

        public void setBufferedImages(BufferedImage[] bufferedImages)
        {
        this.bufferedImages = bufferedImages;
        }
    

        public virtual int32 getTolerance()
        {
        return this.tolerance;
        }
    

        public virtual void setTolerance(int32 tolerance)
        {
        this.tolerance = tolerance;
        }
    }
}

