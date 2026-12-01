// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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

    public class LayerInterfaceFactoryImageItem : ABCustomImageItem
    {
        public Animation[] animationArray;
        public LayerInterfaceFactoryInterface layerInterfaceFactoryInterface;
    

        public this(String label, Image img, int32 layout, String altText, BasicColor basicColor, Animation[] animationArray, LayerInterfaceFactoryInterface layerInterfaceFactoryInterface) : base(label, img, layout, altText, basicColor, 0)
        {
        
        this.animationArray = animationArray;
        this.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface;
        }
    

        public virtual LayerInterfaceFactoryInterface getLayerInterfaceFactoryInterface()
        {
        return this.layerInterfaceFactoryInterface;
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        base.paintXY(graphics, x, y);
        for (int32 index = ((int32)this.animationArray.Count); (--index) >= 0; )
        {
            this.animationArray[index].paintXY(graphics, x, y);
        }
        }
    }
}

