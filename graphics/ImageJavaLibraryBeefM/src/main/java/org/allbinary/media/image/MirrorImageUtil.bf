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

    public class MirrorImageUtil
    {
        public LogUtil logUtil;
        public ImageUtil imageUtil;
        public static MirrorImageUtil instance;

        static this()
        {
            MirrorImageUtil.instance = new MirrorImageUtil();
        }

        public void jfields_MirrorImageUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.imageUtil = ImageUtil.getInstance();
        }
    

        public static MirrorImageUtil getInstance()
        {
        return MirrorImageUtil.instance;
        }
    

        public this()
        {
            this.jfields_MirrorImageUtil();
        }
    

        public virtual BufferedImage getImage(BufferedImage bufferedImage, bool verticle, bool horizontal)
        {
            var bufferedImage = bufferedImage;
        this.logUtil.putF("Starting", this, "getImage");
        BufferedImage newBufferedImage = this.imageUtil.create(bufferedImage.getWidth(null), bufferedImage.getHeight(null));
        Graphics2D g = newBufferedImage.createGraphics();
        if (verticle)
        {
            AffineTransform tx = AffineTransform.getScaleInstance(1, -1);
            tx.translate(0, -((bufferedImage.getHeight(null))));
            AffineTransformOp op = new AffineTransformOp(tx, AffineTransformOp.TYPE_NEAREST_NEIGHBOR);
            bufferedImage = op.filter(bufferedImage, null);
        }
        if (horizontal)
        {
            AffineTransform tx = AffineTransform.getScaleInstance(-1, 1);
            tx.translate(-((bufferedImage.getWidth(null))), 0);
            AffineTransformOp op = new AffineTransformOp(tx, AffineTransformOp.TYPE_NEAREST_NEIGHBOR);
            bufferedImage = op.filter(bufferedImage, null);
        }
        g.drawImage(bufferedImage, 0, 0, bufferedImage.getWidth(null), bufferedImage.getHeight(null), null);
        g.dispose();
        return newBufferedImage;
        }
    

        public virtual BufferedImage[] getImages(BufferedImage bufferedImage, bool verticle, bool horizontal)
        {
        int32 width = bufferedImage.getWidth();
        int32 height = bufferedImage.getHeight();
        int32 cellHeight = height;
        int32 cellWidth = height;
        int32 numberOfFramesPerOrientation = width / cellWidth;
        int32 numberOfFrames = numberOfFramesPerOrientation;
        if (verticle)
        {
            numberOfFrames *= 2;
        }
        if (horizontal)
        {
            numberOfFrames *= 2;
        }
        this.logUtil.putF(JR.cat(JR.cat(JR.cat("numberOfFramesPerOrientation: ", JR.str(numberOfFramesPerOrientation)), " numberOfFrames: "), JR.str(numberOfFrames)), this, "getImages");
        BufferedImage[] bufferedImageArray = new BufferedImage[numberOfFrames];
        int32 y = 0;
        for (int32 index = 0; index < numberOfFramesPerOrientation; index++)
        {
            int32 x = index * cellWidth;
            bufferedImageArray[index] = bufferedImage.getSubimage(x, y, cellWidth, cellHeight);
        }
        for (int32 index = 0; index < numberOfFramesPerOrientation; index++)
        {
            bufferedImageArray[index + numberOfFramesPerOrientation] = this.getImage(bufferedImageArray[index], verticle, horizontal);
        }
        return bufferedImageArray;
        }
    }
}

