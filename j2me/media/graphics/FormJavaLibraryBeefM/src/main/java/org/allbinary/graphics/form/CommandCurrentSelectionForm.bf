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

    public class CommandCurrentSelectionForm : ScrollCurrentSelectionForm, UpdateMyFontInterface
    {
        public Animation[] selectedAnimationArray;
        public Animation[] unSelectedAnimationArray;

        public void jfields_CommandCurrentSelectionForm()
        {
            this.selectedAnimationArray = new Animation[16];
            this.unSelectedAnimationArray = new Animation[16];
        }
    

        public this(String title, ABCustomItem[] items, int32 border, bool moveForSmallScreen, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(title, items, ItemPaintableFactory.getInstance(), border, -3, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor)
        {
            this.jfields_CommandCurrentSelectionForm();
        
        this.initAnimations();
        this.addAll(items);
        }
    

        public override void updateMeasurement(Graphics graphics)
        {
        this.updateAll(graphics, this.getAllitems());
        base.updateMeasurement(graphics);
        }
    

        public void initAnimations()
        {
        Animation nullAnimation = NullAnimationFactory.getFactoryInstance().getInstance(0);
        for (int32 index = ((int32)this.selectedAnimationArray.Count); (--index) >= 0; )
        {
            this.selectedAnimationArray[index] = nullAnimation;
        }
        for (int32 index = ((int32)this.unSelectedAnimationArray.Count); (--index) >= 0; )
        {
            this.unSelectedAnimationArray[index] = nullAnimation;
        }
        }
    

        public void addAll(ABCustomItem[] items)
        {
        for (int32 index = ((int32)items.Count); (--index) >= 0; )
        {
            this.addAt(index, items[index]);
        }
        }
    

        public void addAt(int32 index, ABCustomItem item)
        {
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        BasicColor buttonColor = basicColorFactory.TRANSPARENT_GREY;
        BasicColor selectedButtonColor = basicColorFactory.TRANSPARENT_RED;
        int32 width = item.getMinimumWidth();
        int32 height = item.getMinimumHeight();
        int32 adjustedBorder = 3;
        int32 offset = -(((this.halfBorder + adjustedBorder)));
        int32 rectWidth = (width + this.border) - adjustedBorder;
        int32 rectHeight = (height + this.border) - adjustedBorder;
        if (J2MEUtil.isJ2ME() || J2MEUtil.isHTML())
        {
            this.selectedAnimationArray[index] = new RectangleAdjustedAnimation(rectWidth, rectHeight, offset, offset, selectedButtonColor);
        }
        else
        {
            this.selectedAnimationArray[index] = new RectangleFilledAdjustedAnimation(rectWidth, rectHeight, offset, offset, selectedButtonColor);
        }
        adjustedBorder = 4;
        if (J2MEUtil.isJ2ME() || J2MEUtil.isHTML())
        {
            this.unSelectedAnimationArray[index] = new RectangleAdjustedAnimation(rectWidth, rectHeight, offset, offset, buttonColor);
        }
        else
        {
            this.unSelectedAnimationArray[index] = new RectangleFilledAdjustedAnimation(rectWidth, rectHeight, offset, offset, buttonColor);
        }
        }
    

        public void updateAll(Graphics graphics, ABCustomItem[] items)
        {
        for (int32 index = ((int32)items.Count); (--index) >= 0; )
        {
            items[index].preMeasurement(graphics);
            this.updateAt(index, items[index]);
        }
        }
    

        public void updateAt(int32 index, ABCustomItem item)
        {
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        BasicColor buttonColor = basicColorFactory.TRANSPARENT_GREY;
        BasicColor selectedButtonColor = basicColorFactory.TRANSPARENT_RED;
        int32 width = item.getMinimumWidth();
        int32 height = item.getMinimumHeight();
        int32 adjustedBorder = 3;
        int32 offset = -(((this.halfBorder + adjustedBorder)));
        int32 rectWidth = (width + this.border) - adjustedBorder;
        int32 rectHeight = (height + this.border) - adjustedBorder;
        if (J2MEUtil.isJ2ME() || J2MEUtil.isHTML())
        {
            RectangleAdjustedAnimation rectangleAdjustedAnimation = ((RectangleAdjustedAnimation)(Object)(this.selectedAnimationArray[index]));
            rectangleAdjustedAnimation.setWidth(rectWidth);
            rectangleAdjustedAnimation.setHeight(rectHeight);
            rectangleAdjustedAnimation.setOffsetX(offset);
            rectangleAdjustedAnimation.setOffsetY(offset);
            rectangleAdjustedAnimation.setBasicColorP(selectedButtonColor);
        }
        else
        {
            RectangleFilledAdjustedAnimation rectangleAdjustedAnimation = ((RectangleFilledAdjustedAnimation)(Object)(this.selectedAnimationArray[index]));
            rectangleAdjustedAnimation.setWidth(rectWidth);
            rectangleAdjustedAnimation.setHeight(rectHeight);
            rectangleAdjustedAnimation.setOffsetX(offset);
            rectangleAdjustedAnimation.setOffsetY(offset);
            rectangleAdjustedAnimation.setBasicColorP(selectedButtonColor);
        }
        adjustedBorder = 4;
        if (J2MEUtil.isJ2ME() || J2MEUtil.isHTML())
        {
            RectangleAdjustedAnimation rectangleAdjustedAnimation = ((RectangleAdjustedAnimation)(Object)(this.unSelectedAnimationArray[index]));
            rectangleAdjustedAnimation.setWidth(rectWidth);
            rectangleAdjustedAnimation.setHeight(rectHeight);
            rectangleAdjustedAnimation.setOffsetX(offset);
            rectangleAdjustedAnimation.setOffsetY(offset);
            rectangleAdjustedAnimation.setBasicColorP(buttonColor);
        }
        else
        {
            RectangleFilledAdjustedAnimation rectangleAdjustedAnimation = ((RectangleFilledAdjustedAnimation)(Object)(this.unSelectedAnimationArray[index]));
            rectangleAdjustedAnimation.setWidth(rectWidth);
            rectangleAdjustedAnimation.setHeight(rectHeight);
            rectangleAdjustedAnimation.setOffsetX(offset);
            rectangleAdjustedAnimation.setOffsetY(offset);
            rectangleAdjustedAnimation.setBasicColorP(buttonColor);
        }
        }
    

        public virtual Command getSelectedCommand()
        {
        int32 index = base.getSelectedIndex();
        CommandTextItem commandTextItem = ((CommandTextItem)(Object)(this.get(index)));
        return commandTextItem.getCommand();
        }
    

        public override int32 append_(ABCustomItem item)
        {
        int32 result = base.append_(item);
        this.addAt(result, item);
        return result;
        }
    

        public override void delete_(int32 itemNum)
        {
        base.delete_(itemNum);
        }
    

        public override void deleteAll()
        {
        this.initAnimations();
        base.deleteAll();
        }
    

        public override void insert(int32 itemNum, ABCustomItem item)
        {
        base.insert(itemNum, item);
        }
    

        public override void set(int32 itemNum, ABCustomItem item)
        {
        base.set(itemNum, item);
        }
    

        public override void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        base.paint(graphics);
        }
    

        public override int32 paintItem(Graphics graphics, int32 index, ABCustomItem item, int32 x, int32 y)
        {
        this.selectedAnimationArray[index].paintXY(graphics, x, y);
        return base.paintItem(graphics, index, item, x, y);
        }
    

        public override int32 paintUnselectedItem(Graphics graphics, int32 index, ABCustomItem item, int32 x, int32 y)
        {
        this.unSelectedAnimationArray[index].paintXY(graphics, x, y);
        return base.paintUnselectedItem(graphics, index, item, x, y);
        }
    }
}

