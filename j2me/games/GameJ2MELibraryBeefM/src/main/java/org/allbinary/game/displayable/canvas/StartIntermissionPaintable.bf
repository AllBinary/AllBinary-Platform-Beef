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

    public class StartIntermissionPaintable : InitUpdatePaintable, UpdateMyFontInterface
    {
        public FontDebugFactory fontDebugFactory;
        public BasicColorSetUtil basicSetColorUtil;
        public AllBinaryGameCanvas gameCanvas;
        public String[] stringArray;
        public int32 fontSize;
        public Font font;
        public int32[] lastWidth;
        public MyFontProcessor updateMyFontProcessor;
        public MyFontProcessor myFontProcessor;
        public BasicColor basicColor;
        public int32 color;
        public int32[] lineYOffsetArray;
        public bool hasChanged;
        public int32 anchor;
        public int32 fontHeightP;
        public String BEGIN_LEVEL;
        public String EMPTY_STRING;

        public void jfields_StartIntermissionPaintable()
        {
            this.fontDebugFactory = FontDebugFactory.getInstance();
            this.basicSetColorUtil = BasicColorSetUtil.getInstance();
            this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
            this.myFontProcessor = this.updateMyFontProcessor;
            this.basicColor = BasicColorFactory.getInstance().BLACK;
            this.lineYOffsetArray = NullUtil.getInstance().NULL_INT_ARRAY;
            this.hasChanged = true;
            this.anchor = Anchor.TOP_LEFT;
            this.BEGIN_LEVEL = "Begin Level ";
            this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this(AllBinaryGameCanvas gameCanvas, String[] stringArray, BasicColor basicColor, Font font)
        {
            this.jfields_StartIntermissionPaintable();
        this.gameCanvas = gameCanvas;
        this.stringArray = stringArray;
        this.lastWidth = new int32[((int32)this.stringArray.Count)];
        this.setBasicColorP(basicColor);
        this.color = basicColor.intValue();
        this.fontSize = font.getSize();
        this.font = font;
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.fontHeightP = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public override void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        Font existingFont = graphics.getFont();
        this.fontDebugFactory.setFont(this.font, graphics);
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        this.basicSetColorUtil.setBasicColorP3(graphics, this.basicColor, this.color);
        int32 beginWidth = 0;
        for (int32 index = ((int32)this.lineYOffsetArray.Count) - 1; index >= 0; index--)
        {
            if (this.hasChanged)
            {
                this.lastWidth[index] = (graphics.getFont().stringWidth(this.stringArray[index]) >> 1);
            }
            beginWidth = this.lastWidth[index];
            graphics.drawString(this.stringArray[index], displayInfo.getLastHalfWidth() - beginWidth, displayInfo.getLastHalfHeight() - this.lineYOffsetArray[index], this.anchor);
        }
        this.hasChanged = false;
        this.fontDebugFactory.setFont(existingFont, graphics);
        }
    

        public override void update()
        {
        int32 level = this.gameCanvas.getLayerManager().getGameInfo().getCurrentLevel();
        this.stringArray[0] = JR.toString(new StringMaker().append_(this.BEGIN_LEVEL).appendint(level));
        for (int32 index = ((int32)this.stringArray.Count) - 1; index >= 1; index--)
        {
            this.stringArray[index] = this.EMPTY_STRING;
        }
        }
    

        public override void setBasicColorP(BasicColor basicColor)
        {
        this.basicColor = basicColor;
        }
    

        public virtual BasicColor getBasicColorP()
        {
        return this.basicColor;
        }
    }
}

