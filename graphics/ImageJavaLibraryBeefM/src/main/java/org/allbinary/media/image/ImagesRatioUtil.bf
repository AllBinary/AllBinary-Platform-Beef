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

    public class ImagesRatioUtil
    {
        public LogUtil logUtil;
        public ImageUtil imageUtil;
        public static ImagesRatioUtil instance;

        static this()
        {
            ImagesRatioUtil.instance = new ImagesRatioUtil();
        }

        public void jfields_ImagesRatioUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.imageUtil = ImageUtil.getInstance();
        }
    

        public static ImagesRatioUtil getInstance()
        {
        return ImagesRatioUtil.instance;
        }
    

        public this()
        {
            this.jfields_ImagesRatioUtil();
        }
    

        public virtual bool isEqual(BufferedImage[] bufferedImageArray, int32 totalImages)
        {
        int32 end = totalImages;
        if (((int32)bufferedImageArray.Count) < totalImages)
        {
            end = ((int32)bufferedImageArray.Count);
        }
        double ratio = ((((double)(bufferedImageArray[0].getWidth()))) / bufferedImageArray[0].getHeight());
        for (int32 index = 1; index < end; index++)
        {
            if (ratio != ((((double)(bufferedImageArray[index].getWidth()))) / bufferedImageArray[index].getHeight()))
            {
                return false;
            }
        }
        return true;
        }
    

        public virtual double getAverage(BufferedImage[] bufferedImageArray, int32 totalImages)
        {
        double ratio = 0;
        int32 end = totalImages;
        if (((int32)bufferedImageArray.Count) < totalImages)
        {
            end = ((int32)bufferedImageArray.Count);
        }
        for (int32 index = 0; index < end; index++)
        {
            ratio += ((((double)(bufferedImageArray[index].getWidth()))) / bufferedImageArray[index].getHeight());
        }
        return ((ratio) / end);
        }
    

        public virtual BufferedImage fudge(BufferedImage bufferedImage, double ratio)
        {
        double imageRatio = ((((double)(bufferedImage.getWidth()))) / bufferedImage.getHeight());
        Point point = new Point();
        int32 newHeight = bufferedImage.getHeight();
        int32 newWidth = bufferedImage.getWidth();
        if (ratio > imageRatio)
        {
            newWidth = JR.d2i(((((double)(bufferedImage.getHeight()))) * ratio));
            point.x = (newWidth - bufferedImage.getWidth()) / 2;
        }
        else
        {
            newHeight = JR.d2i(((((double)(bufferedImage.getWidth()))) / ratio));
            point.y = (newHeight - bufferedImage.getHeight()) / 2;
        }
        CommonLabels commonLabels = CommonLabels.getInstance();
        this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.str(commonLabels.WIDTH_LABEL), JR.str(bufferedImage.getWidth())), " newWidth: "), JR.str(newWidth)), JR.str(commonLabels.HEIGHT_LABEL)), JR.str(bufferedImage.getHeight())), " newHeight: "), JR.str(newHeight)), " needed ratio: "), JR.str(((((double)(newWidth))) / newHeight))), this, "fudge");
        BufferedImage newBufferedImage = this.imageUtil.create(newWidth, newHeight);
        Graphics2D g = newBufferedImage.createGraphics();
        if (point.x > 0)
        {
            BufferedImage firstColumnBufferedImage = bufferedImage.getSubimage(0, 0, 1, bufferedImage.getHeight());
            BufferedImage lastColumnBufferedImage = bufferedImage.getSubimage(bufferedImage.getWidth() - 1, 0, 1, bufferedImage.getHeight());
            this.logUtil.putF("Draw some columns to fill in gap", this, "fudge");
            for (int32 index = 0; index < point.x; index++)
            {
                g.drawImage(firstColumnBufferedImage, index, 0, null);
                g.drawImage(lastColumnBufferedImage, newWidth - index, 0, null);
            }
        }
        if (point.y > 0)
        {
            BufferedImage firstRowBufferedImage = bufferedImage.getSubimage(0, 0, bufferedImage.getWidth(), 1);
            BufferedImage lastRowBufferedImage = bufferedImage.getSubimage(0, bufferedImage.getHeight() - 1, bufferedImage.getWidth(), 1);
            this.logUtil.putF("Draw some rows to fill in gap", this, "fudge");
            for (int32 index = 0; index < point.y; index++)
            {
                g.drawImage(firstRowBufferedImage, 0, index, null);
                g.drawImage(lastRowBufferedImage, 0, newHeight - index, null);
            }
        }
        g.drawImage(bufferedImage, point.x, point.y, bufferedImage.getWidth(), bufferedImage.getHeight(), null);
        return newBufferedImage;
        }
    

        public virtual BufferedImage[] fudge(BufferedImage[] bufferedImageArray, int32 totalImages, double ratio)
        {
        int32 end = totalImages;
        if (((int32)bufferedImageArray.Count) < totalImages)
        {
            end = ((int32)bufferedImageArray.Count);
        }
        BufferedImage[] fudgedBufferedImageArray = new BufferedImage[end];
        for (int32 index = 0; index < end; index++)
        {
            fudgedBufferedImageArray[index] = this.fudge(bufferedImageArray[index], ratio);
        }
        return fudgedBufferedImageArray;
        }
    }
}

