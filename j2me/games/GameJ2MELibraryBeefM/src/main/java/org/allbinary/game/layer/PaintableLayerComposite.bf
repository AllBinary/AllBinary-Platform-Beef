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

    public class PaintableLayerComposite : Paintable
    {
        public Layer[] paintableArray;
    

        public this(Layer[] paintableArray)
        {
        this.paintableArray = paintableArray;
        }
    

        public override void paint(Graphics graphics)
        {
        for (int32 index = ((int32)this.paintableArray.Count); (--index) >= 0; )
        {
            this.paintableArray[index].paint(graphics);
        }
        }
    

        public override void paintThreed(Graphics graphics)
        {
        PaintableInterface paintableInterface = null;
        for (int32 index = ((int32)this.paintableArray.Count); (--index) >= 0; )
        {
            paintableInterface = ((PaintableInterface)(Object)(this.paintableArray[index]));
            paintableInterface.paintThreed(graphics);
        }
        }
    }
}

