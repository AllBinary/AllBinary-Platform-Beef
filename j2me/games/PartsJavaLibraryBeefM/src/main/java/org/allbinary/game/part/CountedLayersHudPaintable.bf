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

    public class CountedLayersHudPaintable : PaintableInterface, UpdateMyFontInterface
    {
        public DisplayInfoSingleton displayInfoSingleton;
        public PartInterface[] partInterfaceArray;
        public int32 countedTotalStringColor;
        public int32 countedPartsBorder;
        public int32 startIndex;
        public int32 dropSize;
        public MyFontProcessor myFontProcessor;
        public int32 height;
        public static int32 XXStringWidth;

        static this()
        {
            CountedLayersHudPaintable.XXStringWidth = 0;
        }

        public void jfields_CountedLayersHudPaintable()
        {
            this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
            this.myFontProcessor = new UpdateMyFontProcessor(this);
        }
    

        public this(PartInterface[] partInterfaceArray, int32 dropSize, int32 startIndex, int32 countedTotalStringColor, int32 countedPartsBorder)
        {
            this.jfields_CountedLayersHudPaintable();
        this.partInterfaceArray = partInterfaceArray;
        this.startIndex = startIndex;
        this.countedTotalStringColor = countedTotalStringColor;
        this.countedPartsBorder = countedPartsBorder;
        this.dropSize = dropSize;
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.height = font.getHeight();
        if (this.dropSize > font.getHeight())
        {
            this.height = this.dropSize;
        }
        if (CountedLayersHudPaintable.XXStringWidth == 0)
        {
            String XXString = "XX";
            CountedLayersHudPaintable.XXStringWidth = font.stringWidth(XXString);
        }
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public virtual void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        int32 lastWidth = this.displayInfoSingleton.getLastWidth();
        int32 widthEdge = lastWidth - this.dropSize;
        int32 size = ((int32)this.partInterfaceArray.Count);
        int32 count = 0;
        int32 y = 0;
        CountedLayerInterfaceFactoryPart countedLayerInterfaceFactory = null;
        PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface = null;
        AllBinaryLayer layerInterface = null;
        char16[] charArray = null;
        for (int32 index = this.startIndex; index < size; index++)
        {
            countedLayerInterfaceFactory = ((CountedLayerInterfaceFactoryPart)(Object)(this.partInterfaceArray[index]));
            if (countedLayerInterfaceFactory.getTotal() > 0)
            {
                pickedUpLayerInterfaceFactoryInterface = countedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory();
                layerInterface = pickedUpLayerInterfaceFactoryInterface.getIconLayer();
                y = 40 + (count * this.height);
                layerInterface.setPosition(widthEdge, y, layerInterface.getZP());
                layerInterface.paint(graphics);
                graphics.setColor(this.countedTotalStringColor);
                countedLayerInterfaceFactory.paint(graphics);
                charArray = countedLayerInterfaceFactory.getTotalString();
                graphics.drawChars(charArray, 0, ((int32)charArray.Count), widthEdge - countedLayerInterfaceFactory.getXOffset(), y, 0);
                count++;
            }
        }
        if (count > 0)
        {
            graphics.setColor(this.countedPartsBorder);
            graphics.drawRect(lastWidth - (CountedLayersHudPaintable.XXStringWidth + this.dropSize), 40, CountedLayersHudPaintable.XXStringWidth + this.dropSize, (count * this.height) + 3);
        }
        }
    

        public virtual void paintThreed(Graphics graphics)
        {
        }
    }
}

