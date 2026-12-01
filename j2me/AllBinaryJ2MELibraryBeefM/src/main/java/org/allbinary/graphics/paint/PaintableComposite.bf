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

    public class PaintableComposite : Paintable
    {
        public PaintableInterface[] paintableArray;
    

        public this(PaintableInterface[] paintableArray)
        {
        this.paintableArray = paintableArray;
        }
    

        public override void paint(Graphics graphics)
        {
        for (int32 index = ((int32)this.paintableArray.Count) - 1; index >= 0; index--)
        {
            this.paintableArray[index].paint(graphics);
        }
        }
    

        public override void paintThreed(Graphics graphics)
        {
        for (int32 index = ((int32)this.paintableArray.Count) - 1; index >= 0; index--)
        {
            this.paintableArray[index].paintThreed(graphics);
        }
        }
    }
}

