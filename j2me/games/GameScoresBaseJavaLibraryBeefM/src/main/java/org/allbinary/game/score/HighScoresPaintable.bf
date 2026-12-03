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

    public class HighScoresPaintable : Paintable, ColorChangeListener, UpdateMyFontInterface
    {
        public DisplayInfoSingleton displayInfoSingleton;
        public MyFontProcessor myFontProcessor;
        public BasicColor basicColor;
        public HighScores highScores;
        public int32 anchor;
        public int32 charHeight;

        public void jfields_HighScoresPaintable()
        {
            this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
            this.myFontProcessor = new UpdateMyFontProcessor(this);
            this.basicColor = BasicColorFactory.getInstance().WHITE;
            this.highScores = NullHighScoresSingletonFactory.getInstance();
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public this()
        {
            this.jfields_HighScoresPaintable();
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.charHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ColorChangeEvent colorChangeEvent = ((ColorChangeEvent)(Object)(eventObject));
        this.basicColor = colorChangeEvent.getBasicColorP();
        }
    

        public override void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        int32 width = this.displayInfoSingleton.getLastWidth();
        int32 height = this.displayInfoSingleton.getLastHeight();
        graphics.setColor(this.getBasicColorP().intValue());
        String heading = this.highScores.getHeading();
        int32 topScoresWidth = (graphics.getFont().stringWidth(heading) >> 1);
        int32 charHeight = this.charHeight;
        graphics.drawString(heading, (width >> 1) - topScoresWidth, charHeight, this.anchor);
        graphics.drawString(this.highScores.getColumnOneHeading(), 10, charHeight * 3, this.anchor);
        String columnTwoHeading = this.highScores.getColumnTwoHeading();
        int32 columnTwoHeadingWidth = graphics.getFont().stringWidth(columnTwoHeading);
        graphics.drawString(columnTwoHeading, (width - 10) - columnTwoHeadingWidth, charHeight * 3, this.anchor);
        int32 index = 4;
        int32 largestSecondColumnWidth = columnTwoHeadingWidth;
        BasicArrayList list = this.highScores.getList();
        int32 size = list.size();
        int32 vectorIndex = 0;
        HighScore highScore = null;
        while ((vectorIndex < size) && ((charHeight * index) < (height - (charHeight * 2))))
        {
            highScore = ((HighScore)(Object)(list.objectArray[vectorIndex]));
            int32 nextScoreWidth = graphics.getFont().stringWidth(highScore.getScoreString());
            if (nextScoreWidth > largestSecondColumnWidth)
            {
                largestSecondColumnWidth = nextScoreWidth;
            }
            vectorIndex++;
        }
        vectorIndex = 0;
        while ((vectorIndex < size) && ((charHeight * index) < (height - (charHeight * 2))))
        {
            highScore = ((HighScore)(Object)(list.objectArray[vectorIndex]));
            graphics.drawString(highScore.getName(), 10, charHeight * index, this.anchor);
            graphics.drawString(highScore.getScoreString(), (width - 10) - largestSecondColumnWidth, charHeight * index, this.anchor);
            index++;
            vectorIndex++;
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
    

        public virtual void setHighScores(HighScores highScores)
        {
        this.highScores = highScores;
        }
    }
}

