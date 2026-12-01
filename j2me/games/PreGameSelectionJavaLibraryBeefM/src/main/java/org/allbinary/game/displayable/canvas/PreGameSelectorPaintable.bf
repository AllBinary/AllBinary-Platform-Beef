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

    public class PreGameSelectorPaintable : InitUpdatePaintable
    {
        public String title;
        public CanvasDrawLineString canvasDrawLineString;
        public PreGameScrollSelectionForm preGameScrollSelectionForm;
    

        public this(String title, PreGameScrollSelectionForm preGameScrollSelectionForm)
        {
        this.title = title;
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        this.canvasDrawLineString = new CanvasDrawLineString(displayInfo.getLastHalfWidth(), 0);
        this.preGameScrollSelectionForm = preGameScrollSelectionForm;
        }
    

        public override void update()
        {
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        this.canvasDrawLineString = new CanvasDrawLineString(displayInfo.getLastHalfWidth(), 0);
        }
    

        public override void paint(Graphics graphics)
        {
        graphics.setColor(BasicColorFactory.getInstance().WHITE.intValue());
        this.canvasDrawLineString.paint(graphics, this.title, 0);
        this.getPreGameSelectionForm().paint(graphics);
        }
    

        public virtual PreGameScrollSelectionForm getPreGameSelectionForm()
        {
        return this.preGameScrollSelectionForm;
        }
    }
}

