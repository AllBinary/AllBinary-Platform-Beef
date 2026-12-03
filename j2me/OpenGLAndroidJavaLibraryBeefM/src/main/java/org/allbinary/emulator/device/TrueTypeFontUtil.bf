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
        public LogUtil logUtil;
        public PreResourceImageUtil preResourceImageUtil;
        public int32 realFontSize;
        public OpenGLESImage fontImage;
        public static TrueTypeFontUtil instance;

        static this()
        {
            TrueTypeFontUtil.instance = new TrueTypeFontUtil();
        }

        public void jfields_TrueTypeFontUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.preResourceImageUtil = PreResourceImageUtil.getInstance();
            this.realFontSize = 18;
            this.fontImage = OpenGLESImage.NULL_OPENGL_IMAGE;
        }
    

        public static TrueTypeFontUtil getInstance()
        {
        return TrueTypeFontUtil.instance;
        }
    

        public this() : base(1)
        {
            this.jfields_TrueTypeFontUtil();
        
        }
    

        public virtual void saveFontAtlasAsFile()
        {
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            File file = ResourceUtil.getInstance().getContext().getFilesDir();
            String path = JR.cat(JR.str(file.getAbsolutePath()), JR.str(CanvasStrings.getInstance().FONT_ATLAS));
            this.logUtil.putF(path, this, commonStrings.CONSTRUCTOR);
            FileOutputStream fos = new FileOutputStream(path);
            Bitmap bitmap = (((AndroidImageInterface)(Object)(this.fontImage.openGLBitmap.getImage()))).getBitmap();
            bitmap.compress(Bitmap.CompressFormat.PNG, 100, fos);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.EXCEPTION, e);
        }
        }
    

        public virtual Image getFontBitmapGL(GL10 gl, String filename, int32 cellSize, BasicColor basicColor)
        {
        if (JR.same(this.fontImage, OpenGLESImage.NULL_OPENGL_IMAGE))
        {
            int32 cellsPerRow2 = this.CELLS_PER_ROW * 2;
            int32 cellsPerRow3 = this.CELLS_PER_ROW * 3;
            int32 cellsPerRow4 = this.CELLS_PER_ROW * 4;
            int32 cellsPerRow5 = this.CELLS_PER_ROW * 5;
            int32 cellsPerRow6 = this.CELLS_PER_ROW * 6;
            int32 cellsPerRow7 = this.CELLS_PER_ROW * 7;
            Typeface typeface = Typeface.DEFAULT;
            int32 textureSize = this.getAsTextureSize(this.CELLS_PER_ROW * cellSize);
            Bitmap bitmap = Bitmap.createBitmap(textureSize, textureSize, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(bitmap);
            Paint paint = new Paint();
            paint.setTypeface(typeface);
            paint.setTextSize(((float)(this.realFontSize)));
            paint.setAlpha(((int32)(basicColor.alpha)));
            paint.setColor(basicColor.intValue());
            int32 biggestHeight = 0;
            Rect bounds = new Rect();
            int32 x = 0;
            int32 y = 0;
            for (int32 index = 0; index < this.size; index++)
            {
                this.characterArray[0] = JString.charAt(this.pattern, index);
                paint.getTextBounds(this.characterArray, 0, 1, bounds);
                this._characterWidth[index] = bounds.right;
                if ((bounds.bottom - bounds.top) > biggestHeight)
                {
                    biggestHeight = bounds.bottom - bounds.top;
                }
                x = (index % this.CELLS_PER_ROW) * cellSize;
                x += (cellSize >> 1);
                x -= (this._characterWidth[index] >> 1);
                y = 0;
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
                canvas.drawText(this.characterArray, 0, 1, (((float)(x))) - 3, (((float)(y))) - 6, paint);
            }
            canvas.save();
            Image image = AndroidImmutableImage.create(bitmap);
            this.fontImage = ((OpenGLESImage)(Object)(this.preResourceImageUtil.encapsulate(image)));
            return this.fontImage;
        }
        else
        {
            return this.fontImage;
        }
        }
    

        public virtual int32[] getFontWidths(String filename, int32 fontSize)
        {
        Typeface typeface = Typeface.DEFAULT;
        Paint paint = new Paint();
        paint.setTypeface(typeface);
        paint.setTextSize(((float)(fontSize)));
        paint.setARGB(255, 255, 255, 255);
        Rect bounds = new Rect();
        for (int32 index = 0; index < this.size; index++)
        {
            this.characterArray[0] = JString.charAt(this.pattern, index);
            paint.getTextBounds(this.characterArray, 0, 1, bounds);
            if (index < this.lastCapIndex)
            {
                if (this.characterArray[0] == ((char16)'1'))
                {
                    this._characterWidth[index] = bounds.right + 3;
                }
                else if (((((((this.characterArray[0] == ((char16)'J')) || (this.characterArray[0] == ((char16)'V'))) || (this.characterArray[0] == ((char16)'2'))) || (this.characterArray[0] == ((char16)'9'))) || (this.characterArray[0] == ((char16)'I'))) || (this.characterArray[0] == ((char16)'N'))) || (this.characterArray[0] == ((char16)'U')))
                {
                    this._characterWidth[index] = bounds.right + 1;
                }
                else if ((((this.characterArray[0] == ((char16)'4')) || (this.characterArray[0] == ((char16)'C'))) || (this.characterArray[0] == ((char16)'E'))) || (this.characterArray[0] == ((char16)'O')))
                {
                    this._characterWidth[index] = bounds.right - 2;
                }
                else if ((((((this.characterArray[0] == ((char16)'B')) || (this.characterArray[0] == ((char16)'D'))) || (this.characterArray[0] == ((char16)'G'))) || (this.characterArray[0] == ((char16)'H'))) || (this.characterArray[0] == ((char16)'T'))) || (this.characterArray[0] == ((char16)'W')))
                {
                    this._characterWidth[index] = bounds.right - 3;
                }
                else if (((this.characterArray[0] == ((char16)'A')) || (this.characterArray[0] == ((char16)'Q'))) || (this.characterArray[0] == ((char16)'R')))
                {
                    this._characterWidth[index] = bounds.right - 5;
                }
                else if (this.characterArray[0] == ((char16)'M'))
                {
                    this._characterWidth[index] = bounds.right - 6;
                }
                else if (this.characterArray[0] == ((char16)'m'))
                {
                    this._characterWidth[index] = bounds.right - 8;
                }
                else
                {
                    this._characterWidth[index] = bounds.right;
                }
            }
            else
            {
                if (this.characterArray[0] == ((char16)' '))
                {
                    this._characterWidth[index] = bounds.right + 10;
                }
                else if ((((((this.characterArray[0] == ((char16)'l')) || (this.characterArray[0] == ((char16)'i'))) || (this.characterArray[0] == ((char16)'j'))) || (this.characterArray[0] == ((char16)'.'))) || (this.characterArray[0] == ((char16)'!'))) || (this.characterArray[0] == ((char16)'|')))
                {
                    this._characterWidth[index] = bounds.right + 6;
                }
                else if ((((this.characterArray[0] == ((char16)'f')) || (this.characterArray[0] == ((char16)'t'))) || (this.characterArray[0] == ((char16)'u'))) || (this.characterArray[0] == ((char16)'v')))
                {
                    this._characterWidth[index] = bounds.right + 1;
                }
                else if (this.characterArray[0] == ((char16)'r'))
                {
                    this._characterWidth[index] = bounds.right + 2;
                }
                else if ((((this.characterArray[0] == ((char16)'a')) || (this.characterArray[0] == ((char16)'b'))) || (this.characterArray[0] == ((char16)'g'))) || (this.characterArray[0] == ((char16)'u')))
                {
                    this._characterWidth[index] = bounds.right - 1;
                }
                else if ((this.characterArray[0] == ((char16)'o')) || (this.characterArray[0] == ((char16)'e')))
                {
                    this._characterWidth[index] = bounds.right - 2;
                }
                else if (this.characterArray[0] == ((char16)'m'))
                {
                    this._characterWidth[index] = bounds.right - 7;
                }
                else
                {
                    this._characterWidth[index] = bounds.right;
                }
            }
        }
        this._characterWidth[0] = (fontSize >> 1) - 2;
        return this._characterWidth;
        }
    }
}

