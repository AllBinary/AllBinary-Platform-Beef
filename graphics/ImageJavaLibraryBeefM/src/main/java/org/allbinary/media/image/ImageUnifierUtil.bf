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

    public class ImageUnifierUtil
    {
        public LogUtil logUtil;
        public ImageUtil imageUtil;
        public static ImageUnifierUtil instance;

        static this()
        {
            ImageUnifierUtil.instance = new ImageUnifierUtil();
        }

        public void jfields_ImageUnifierUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.imageUtil = ImageUtil.getInstance();
        }
    

        public static ImageUnifierUtil getInstance()
        {
        return ImageUnifierUtil.instance;
        }
    

        public this()
        {
            this.jfields_ImageUnifierUtil();
        }
    

        public virtual GraphicsConfiguration getDefaultConfiguration()
        {
        GraphicsEnvironment ge = GraphicsEnvironment.getLocalGraphicsEnvironment();
        GraphicsDevice gd = ge.getDefaultScreenDevice();
        return gd.getDefaultConfiguration();
        }
    

        public virtual BufferedImage getImage(BufferedImage[] bufferedImageArray, ImageUnifierProperties imageUnifierProperties)
        {
        BufferedImage newBufferedImage = this.imageUtil.create(imageUnifierProperties.getWidth(), imageUnifierProperties.getHeight());
        CommonLabels commonLabels = CommonLabels.getInstance();
        this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.cat("Setting Image - ", JR.str(commonLabels.WIDTH_LABEL)), JR.str(newBufferedImage.getWidth())), JR.str(commonLabels.HEIGHT_LABEL)), JR.str(newBufferedImage.getHeight())), this, "getImage");
        Graphics2D g = newBufferedImage.createGraphics();
        int32 columnIndex = 0;
        int32 rowIndex = 0;
        for (int32 index = 0; index < ((int32)bufferedImageArray.Count); index++)
        {
            int32 x = imageUnifierProperties.getImageUnifierCell().getWidth().intValue() * (columnIndex++);
            int32 y = imageUnifierProperties.getImageUnifierCell().getHeight().intValue() * rowIndex;
            this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat("Adding Image: ", JR.str(index)), " x: "), JR.str(x)), " y: "), JR.str(y)), this, "getImage");
            g.drawImage(bufferedImageArray[index], x, y, imageUnifierProperties.getImageUnifierCell().getWidth().intValue(), imageUnifierProperties.getImageUnifierCell().getHeight().intValue(), null);
            int32 totalColumnsMinusOne = (imageUnifierProperties.getColumns().intValue() - 1);
            if (columnIndex > totalColumnsMinusOne)
            {
                rowIndex++;
                columnIndex = 0;
            }
        }
        g.dispose();
        return newBufferedImage;
        }
    }
}

