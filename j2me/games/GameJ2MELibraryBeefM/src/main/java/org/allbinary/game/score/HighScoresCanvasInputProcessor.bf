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

    public class HighScoresCanvasInputProcessor : PlayerGameInput
    {
        public HighScoresCanvas highScoresCanvas;
    

        public this(HighScoresCanvas highScoresCanvas) : base(new BasicArrayListD(), new BasicArrayListD(), -1)
        {
        
        this.highScoresCanvas = highScoresCanvas;
        }
    

        public virtual void open()
        {
        }
    

        public virtual void close()
        {
        }
    

        public override void onPressGameKeyEvent(GameKeyEvent gameKeyEvent)
        {
        base.onPressGameKeyEvent(gameKeyEvent);
        this.update();
        }
    

        public override void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
        {
        base.onDownGameKeyEvent(gameKeyEvent);
        this.update();
        }
    

        public override void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
        {
        base.onUpGameKeyEvent(gameKeyEvent);
        this.update();
        }
    

        public virtual void paint(Graphics graphics)
        {
        }
    

        public virtual HighScoresCanvas getHighScoresCanvas()
        {
        return this.highScoresCanvas;
        }
    }
}

