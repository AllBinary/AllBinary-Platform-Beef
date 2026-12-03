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

    public class TrueTypeFontUtil : TrueTypeFontUtilBase
    {
        public PreResourceImageUtil preResourceImageUtil;
        public float[] widthFloatArray;
        public OpenGLESImage fontImage;
        public float widthScale;
        public static TrueTypeFontUtil instance;

        static this()
        {
            TrueTypeFontUtil.instance = new TrueTypeFontUtil();
        }

        public void jfields_TrueTypeFontUtil()
        {
            this.preResourceImageUtil = PreResourceImageUtil.getInstance();
            this.fontImage = OpenGLESImage.NULL_OPENGL_IMAGE;
        }
    

        public static TrueTypeFontUtil getInstance()
        {
        return TrueTypeFontUtil.instance;
        }
    

        public this() : base(2)
        {
            this.jfields_TrueTypeFontUtil();
        
        if (AvianUtil.isAvian())
        {
            this.widthFloatArray = new float[] (1504.0f, 967.0f, 527.0f, 961.0f, 957.0f, 1087.0f, 920.0f, 954.0f, 973.0f, 961.0f, 955.0f, 1296.0f, 1013.0f, 1106.0f, 1167.0f, 815.0f, 815.0f, 1216.0f, 1110.0f, 170.0f, 520.0f, 1056.0f, 815.0f, 1448.0f, 1142.0f, 1345.0f, 927.0f, 1345.0f, 1030.0f, 920.0f, 1096.0f, 1119.0f, 1219.0f, 1841.0f, 1166.0f, 1147.0f, 1005.0f, 879.0f, 965.0f, 792.0f, 964.0f, 927.0f, 753.0f, 1034.0f, 916.0f, 196.0f, 469.0f, 877.0f, 166.0f, 1563.0f, 916.0f, 1007.0f, 965.0f, 964.0f, 631.0f, 777.0f, 649.0f, 917.0f, 1026.0f, 1548.0f, 993.0f, 1028.0f, 795.0f, 241.0f, 798.0f, 241.0f, 905.0f, 1477.0f, 393.0f, 961.0f, 961.0f, 961.0f, 961.0f, 555.0f, 1029.0f, 1010.0f, 1378.0f, 952.0f, 952.0f, 952.0f, 952.0f, 463.0f, 463.0f, 926.0f, 961.0f, 491.0f, 930.0f, 457.0f, 457.0f, 644.0f, 643.0f, 326.0f, 186.0f, 1219.0f, 241.0f, 1599.0f, 961.0f, 302.0f, 711.0f, 961.0f, 961.0f, 710.0f, 141.0f, 1504.0f, 1504.0f, 1504.0f, 1504.0f, 1504.0f, 1504.0f, 1504.0f, 1504.0f);
        }
        else
        {
            this.widthFloatArray = new float[] (1504.0f, 967.0f, 527.0f, 961.0f, 957.0f, 1087.0f, 920.0f, 954.0f, 973.0f, 961.0f, 955.0f, 1296.0f, 1013.0f, 1106.0f, 1167.0f, 815.0f, 815.0f, 1216.0f, 1110.0f, 170.0f, 520.0f, 1056.0f, 815.0f, 1448.0f, 1142.0f, 1345.0f, 927.0f, 1345.0f, 1030.0f, 920.0f, 1096.0f, 1119.0f, 1219.0f, 1841.0f, 1166.0f, 1147.0f, 1005.0f, 879.0f, 965.0f, 792.0f, 964.0f, 927.0f, 753.0f, 1034.0f, 916.0f, 196.0f, 469.0f, 877.0f, 166.0f, 1563.0f, 916.0f, 1007.0f, 965.0f, 964.0f, 631.0f, 777.0f, 649.0f, 917.0f, 1026.0f, 1548.0f, 993.0f, 1028.0f, 795.0f, 241.0f, 798.0f, 241.0f, 905.0f, 1477.0f, 393.0f, 961.0f, 555.0f, 1029.0f, 1010.0f, 1378.0f, 952.0f, 463.0f, 463.0f, 926.0f, 961.0f, 491.0f, 930.0f, 457.0f, 457.0f, 644.0f, 643.0f, 326.0f, 186.0f, 1219.0f, 241.0f, 1599.0f, 961.0f, 302.0f, 711.0f, 961.0f, 961.0f, 710.0f, 141.0f, 1504.0f, 1504.0f);
        }
        this.widthScale = (((this.scale == 2)) ? (1.2f) : (1.0f));
        }
    

        public virtual Image getFontBitmapGL(GL10 gl, String filename, int32 cellSize, BasicColor basicColor)
        {
        {
            if (JR.same(this.fontImage, OpenGLESImage.NULL_OPENGL_IMAGE))
            {
                CanvasStrings canvasStrings = CanvasStrings.getInstance();
                OpenGLCapabilities openGLCapabilities = OpenGLCapabilities.getInstance();
                if (openGLCapabilities.isTextureSizeValid(1024) && (this.scale == 2))
                {
                    String FONT_ATLAS_1024 = "/font_1024.png";
                    Image image = Image.createImageFromInputStream(ResourceUtil.getInstance().getResourceAsStream(FONT_ATLAS_1024));
                    image.setName(canvasStrings.FONT_ATLAS);
                    this.fontImage = ((OpenGLESImage)(Object)(this.preResourceImageUtil.encapsulate(image)));
                }
                else if (openGLCapabilities.isTextureSizeValid(512))
                {
                    String FONT_ATLAS_512 = "/font_512.png";
                    Image image = Image.createImageFromInputStream(ResourceUtil.getInstance().getResourceAsStream(FONT_ATLAS_512));
                    image.setName(canvasStrings.FONT_ATLAS);
                    this.fontImage = ((OpenGLESImage)(Object)(this.preResourceImageUtil.encapsulate(image)));
                }
                else
                {
                    String FONT_ATLAS_512 = "/font_512.png";
                    Image image = Image.createImageFromInputStream(ResourceUtil.getInstance().getResourceAsStream(FONT_ATLAS_512));
                    image.setName(canvasStrings.FONT_ATLAS);
                    this.fontImage = ((OpenGLESImage)(Object)(this.preResourceImageUtil.encapsulate(image)));
                }
                return this.fontImage;
            }
            else
            {
                return this.fontImage;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.EXCEPTION, e);
            { JR.Throw(new JRuntimeException()); return default; }
        }
        }
    

        public virtual void saveFontAtlasAsFile()
        {
        Image image = this.getFontBitmap(null, this.cellSize, BasicColorFactory.getInstance().WHITE);
        ImageLoader imageLoader = new ImageLoader();
        int32 width = image.getWidth();
        int32 height = image.getHeight();
        int32[] pixels = new int32[width * height];
        image.getRGB(pixels, 0, width, 0, 0, width, height);
        ImageData imageData = new ImageData(width, height, 32, new PaletteData(0xFF0000, 0xFF00, 0xFF));
        for (int32 index = 0; index < ((int32)pixels.Count); index++)
        {
            pixels[index] &= 0xFFFFFF;
        }
        for (int32 row = 0; row < height; row++)
        {
            imageData.setPixels(0, row, width, pixels, row * width);
        }
        imageData.transparentPixel = imageData.getPixel(0, 0);
        imageLoader.data = new ImageData[] (imageData);
        imageLoader.save(JR.cat(JR.str(CommonSeps.getInstance().PERIOD), JR.str(CanvasStrings.getInstance().FONT_ATLAS)), SWT.IMAGE_PNG);
        }
    

        public virtual Image getFontBitmap(String filename, int32 cellSize, BasicColor basicColor)
        {
        int32 cellsPerRow2 = this.CELLS_PER_ROW * 2;
        int32 cellsPerRow3 = this.CELLS_PER_ROW * 3;
        int32 cellsPerRow4 = this.CELLS_PER_ROW * 4;
        int32 cellsPerRow5 = this.CELLS_PER_ROW * 5;
        int32 cellsPerRow6 = this.CELLS_PER_ROW * 6;
        int32 cellsPerRow7 = this.CELLS_PER_ROW * 7;
        Image image = Image.createImageWH(this.textureSize, this.textureSize);
        Graphics graphics = image.getGraphics();
        graphics.setColor(basicColor.intValue());
        int32 biggestHeight = 0;
        Rectangle bounds = new Rectangle(PointFactory.getInstance().createXY(0, 0), cellSize, cellSize);
        int32 x = 0;
        int32 y = 0;
        for (int32 index = 0; index < this.size; index++)
        {
            this.characterArray[0] = this.pattern.charAt(index);
            this._characterWidth[index] = bounds.getMaxX();
            if ((bounds.getMaxY() - bounds.getPoint().getX()) > biggestHeight)
            {
                biggestHeight = bounds.getMaxY() - bounds.getPoint().getX();
            }
            x = (index % this.CELLS_PER_ROW) * cellSize;
            x += (cellSize >> 1);
            x -= (this._characterWidth[index] >> 1);
            y = -(((cellSize >> 1)));
            if (index >= this.CELLS_PER_ROW)
            {
                y += cellSize;
            }
            if (index >= cellsPerRow2)
            {
                y += cellSize;
            }
            if (index >= cellsPerRow3)
            {
                y += cellSize;
            }
            if (index >= cellsPerRow4)
            {
                y += cellSize;
            }
            if (index >= cellsPerRow5)
            {
                y += cellSize;
            }
            if (index >= cellsPerRow6)
            {
                y += cellSize;
            }
            if (index >= cellsPerRow7)
            {
                y += cellSize;
            }
            y += cellSize;
            y -= (cellSize >> 2);
            graphics.drawChar(this.characterArray[0], x, y, 0);
        }
        return image;
        }
    

        public virtual int32[] getFontWidths(String filename, int32 fontSize)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        for (int32 index = 0; index < this.size; index++)
        {
            this.characterArray[0] = this.pattern.charAt(index);
            if (this.characterArray[0] == ((char16)' '))
            {
                this._characterWidth[index] = (fontSize / 4);
            }
            else
            {
                int32 shortPatternIndex = JString.indexOf(this.shortPattern, this.characterArray[0]);
                int32 w = (JR.d2i((this.widthFloatArray[shortPatternIndex] / 75))) + 19;
                this._characterWidth[index] = w;
                if ((this.characterArray[0] == ((char16)'.')) || (this.characterArray[0] == ((char16)'1')))
                {
                    this._characterWidth[index] += 4;
                }
                if ((this.characterArray[0] >= ((char16)'a')) && (this.characterArray[0] < ((char16)'k')))
                {
                    this._characterWidth[index] -= 2;
                }
                if ((this.characterArray[0] >= ((char16)'k')) && (this.characterArray[0] < ((char16)'v')))
                {
                    this._characterWidth[index] -= 4;
                }
                if ((this.characterArray[0] >= ((char16)'v')) && (this.characterArray[0] < ((char16)'z')))
                {
                    this._characterWidth[index] -= 8;
                }
                if (this.characterArray[0] == ((char16)'D'))
                {
                    this._characterWidth[index] -= 4;
                }
                if ((this.characterArray[0] >= ((char16)'A')) && (this.characterArray[0] <= ((char16)'Z')))
                {
                    this._characterWidth[index] -= 2;
                }
            }
            this._characterWidth[index] = ((int32)((this._characterWidth[index] * this.widthScale)));
        }
        return this._characterWidth;
        }
    }
}

