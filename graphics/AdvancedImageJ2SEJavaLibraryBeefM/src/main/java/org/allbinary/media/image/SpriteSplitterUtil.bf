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

    public class SpriteSplitterUtil
    {
        public LogUtil logUtil;
        public CommonSeps commonSeps;
        public CommonStrings commonStrings;
        public String[] ANIMATIONS_LABELS;
        public String DIRECTIONAL_ANIMATIONS;
        public String HORIZONTAL_ANIMATIONS;
        public String HORIZONTAL_SPRITE;
        public String[] ROW_NAME;
        public String _ROW;
        public static SpriteSplitterUtil instance;

        static this()
        {
            SpriteSplitterUtil.instance = new SpriteSplitterUtil();
        }

        public this()
        {
            this.jfields_SpriteSplitterUtil();
        }

        public void jfields_SpriteSplitterUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.ANIMATIONS_LABELS = new String[] ("Row Total:", "Column Total:", "Column Total:", "Row Total:", "Column Total:", "Row Total:");
            this.DIRECTIONAL_ANIMATIONS = "Directional DLRU";
            this.HORIZONTAL_ANIMATIONS = "Horizontal Animations";
            this.HORIZONTAL_SPRITE = "Horizontal A=R=Y F=C=X";
            this.ROW_NAME = new String[] ("idle", "walk", "attack", "defeat");
            this._ROW = "_row";
        }
    

        public static SpriteSplitterUtil getInstance()
        {
        return SpriteSplitterUtil.instance;
        }
    

        public virtual void process(ImageProcessorInput imageProcessorInput, int32 totalFrames, int32 totalAnimations, int32 widthReduction, int32 heightReduction, int32 increaseWidth, int32 increaseHeight, String spriteType, ImageProcessedVisitor visitor)
        {
        BufferedImage bufferedImage = null;
        BufferedImage[][] generatedBufferedImageArray = null;
        BufferedImage[] bufferedImageArray = imageProcessorInput.getBufferedImageArray();
        for (int32 index = 0; index < ((int32)bufferedImageArray.Count); index++)
        {
            bufferedImage = bufferedImageArray[index];
            this.logUtil.putF(spriteType, this, this.commonStrings.RUN);
            if (JR.sameString(spriteType, this.HORIZONTAL_SPRITE))
            {
                int32 cellHeight = bufferedImage.getHeight() / totalAnimations;
                int32 cellWidth = bufferedImage.getWidth() / totalFrames;
                int32 columns = totalFrames;
                int32 rows = totalAnimations;
                generatedBufferedImageArray = JR.newArray2<BufferedImage>(rows, columns);
                this.logUtil.putF(JR.cat(JR.cat(JR.cat("Processing Individual Cells columns: ", JR.str(columns)), " rows: "), JR.str(rows)), this, this.commonStrings.RUN);
                this.logUtil.putF(JR.cat(JR.cat(JR.cat("Processing Individual Cells cellHeight: ", JR.str(cellHeight)), " cellWidth: "), JR.str(cellWidth)), this, this.commonStrings.RUN);
                ImageUtil imageUtil = ImageUtil.getInstance();
                String nameEnding = null;
                int32 x = 0;
                int32 y = 0;
                for (int32 index2 = 0; index2 < rows; index2++)
                {
                    y = cellHeight * index2;
                    for (int32 index3 = 0; index3 < columns; index3++)
                    {
                        x = cellWidth * index3;
                        generatedBufferedImageArray[index2][index3] = bufferedImage.getSubimage(x + widthReduction, y + heightReduction, cellWidth - (widthReduction * 2), cellHeight - (heightReduction * 2));
                        if ((increaseWidth != 0) || (increaseHeight != 0))
                        {
                            generatedBufferedImageArray[index2][index3] = imageUtil.createBufferedImageAllowTranslate(generatedBufferedImageArray[index2][index3], cellWidth + increaseWidth, cellHeight + increaseHeight, false, true);
                        }
                        nameEnding = JR.toString(new StringMaker().appendint(index2).append_(this.commonSeps.UNDERSCORE).appendint(index3));
                        visitor.visit(generatedBufferedImageArray[index2][index3], nameEnding, index);
                    }
                }
                this.logUtil.putF("Processing Rows from Cells", this, this.commonStrings.RUN);
                ImageUnifierProperties imageUnifierProperties = new ImageUnifierProperties();
                imageUnifierProperties.setRows(JInteger.valueOf(1));
                imageUnifierProperties.setColumns(JInteger.valueOf(columns));
                ImageUnifierCell imageUnifierCell = new ImageUnifierCell(JInteger.valueOf(cellWidth - (2 * widthReduction)), JInteger.valueOf(cellHeight - (2 * heightReduction)));
                imageUnifierProperties.setImageUnifierCell(imageUnifierCell);
                for (int32 index2 = 0; index2 < rows; index2++)
                {
                    y = cellHeight * index2;
                    BufferedImage[] tempBufferedImageArray = new BufferedImage[columns];
                    for (int32 index3 = 0; index3 < columns; index3++)
                    {
                        tempBufferedImageArray[index3] = generatedBufferedImageArray[index2][index3];
                        nameEnding = JR.toString(new StringMaker().appendint(index2).append_(this.commonSeps.UNDERSCORE).appendint(1).append_(this._ROW));
                    }
                    BufferedImage generatedBufferedImage = ImageUnifierUtil.getInstance().getImage(tempBufferedImageArray, imageUnifierProperties);
                    visitor.visit(generatedBufferedImage, nameEnding, index);
                }
            }
            else if (JR.sameString(spriteType, this.HORIZONTAL_ANIMATIONS))
            {
            }
            else if (JR.sameString(spriteType, this.DIRECTIONAL_ANIMATIONS))
            {
                int32 totalFrames2 = 4;
                int32 cellHeight = bufferedImage.getHeight() / totalFrames2;
                int32 cellWidth = bufferedImage.getWidth() / totalAnimations;
                int32 columns = totalAnimations;
                int32 rows = totalFrames2;
                generatedBufferedImageArray = JR.newArray2<BufferedImage>(rows, columns);
                this.logUtil.putF("Processing Individual Cells for each Direction", this, this.commonStrings.RUN);
                String nameEnding = null;
                int32 x = 0;
                int32 y = 0;
                for (int32 index2 = 0; index2 < rows; index2++)
                {
                    y = cellHeight * index2;
                    for (int32 index3 = 0; index3 < columns; index3++)
                    {
                        x = cellWidth * index3;
                        generatedBufferedImageArray[index2][index3] = bufferedImage.getSubimage(x + widthReduction, y + heightReduction, cellWidth - (widthReduction * 2), cellHeight - (heightReduction * 2));
                        if ((increaseWidth != 0) || (increaseHeight != 0))
                        {
                            generatedBufferedImageArray[index2][index3] = ImageUtil.getInstance().createBufferedImageAllowTranslate(generatedBufferedImageArray[index2][index3], cellWidth + increaseWidth, cellHeight + increaseHeight, false, true);
                        }
                        nameEnding = JR.toString(new StringMaker().append_(this.commonStrings.DIRECTION_NAME[index2]).append_(this.commonSeps.UNDERSCORE).appendint(index3));
                        visitor.visit(generatedBufferedImageArray[index2][index3], nameEnding, index);
                    }
                }
                ImageUnifierProperties imageUnifierProperties = new ImageUnifierProperties();
                imageUnifierProperties.setRows(JInteger.valueOf(1));
                imageUnifierProperties.setColumns(JInteger.valueOf(columns));
                ImageUnifierCell imageUnifierCell = new ImageUnifierCell(JInteger.valueOf(cellWidth - (2 * widthReduction)) + increaseWidth, JInteger.valueOf((cellHeight - (2 * heightReduction)) + increaseHeight));
                imageUnifierProperties.setImageUnifierCell(imageUnifierCell);
                this.logUtil.putF("Processing Rows from Cells for each Direction", this, this.commonStrings.RUN);
                for (int32 index2 = 0; index2 < rows; index2++)
                {
                    y = cellHeight * index2;
                    BufferedImage[] tempBufferedImageArray = new BufferedImage[columns];
                    for (int32 index3 = 0; index3 < columns; index3++)
                    {
                        tempBufferedImageArray[index3] = generatedBufferedImageArray[index2][index3];
                        nameEnding = JR.toString(new StringMaker().append_(this.commonStrings.DIRECTION_NAME[index2]).append_(this.commonSeps.UNDERSCORE).appendint(1).append_(this._ROW));
                    }
                    BufferedImage generatedBufferedImage = ImageUnifierUtil.getInstance().getImage(tempBufferedImageArray, imageUnifierProperties);
                    visitor.visit(generatedBufferedImage, nameEnding, index);
                }
            }
        }
        }
    }
}

