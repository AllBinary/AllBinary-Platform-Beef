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

    public class ScrollSelectionForm : PaintableForm
    {
        public RectangleCollisionUtil rectangleCollisionUtil;
        public int32 border;
        public int32 halfBorder;
        public BasicColor buttonBasicColor;
        public ItemIndexPaintable scrollSelectionFormFormTypeItemIndexPaintable;
        public ItemIndexDx formTypeItemIndexDx;
        public ItemPaintable paintable;
        public int32 adjustedExtraBorder;
        public static Object NULL_SCROLL_SELECTION_FORM;
        public static Object NULL_SCROLL_SELECTION_HORIZONTAL_FORM;
        public const String INSIDE_FORM = " inside form";
        public const String IS_IN_FORM = "isInForm";
        public const String GET_SELECTED_INDEX = "getSelectedIndexForPoint";

        static this()
        {
            ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM = NullUtil.getInstance().NULL_OBJECT;
            ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_ScrollSelectionForm()
        {
            this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
            this.scrollSelectionFormFormTypeItemIndexPaintable = ItemIndexPaintable.getInstance();
            this.formTypeItemIndexDx = ItemIndexDx.getInstance();
            this.paintable = ItemPaintableFactory.getInstance();
        }
    

        public static PaintableForm createForm(String title, ABCustomItem[] items, ItemPaintableFactory formPaintableFactory, int32 border, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
        {
        {
            if (JR.same(formPaintableFactory, ItemPaintableFactory.getInstance()))
            {
                return new ScrollSelectionForm(title, items, formPaintableFactory, border, -3, backgroundBasicColor, foregroundBasicColor);
            }
            else
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                LogUtil logUtil = LogUtil.getInstance();
                logUtil.putF(commonStrings.EXCEPTION, logUtil, commonStrings.EXCEPTION);
                return PaintableForm.getNullPaintableForm();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            LogUtil logUtil = LogUtil.getInstance();
            logUtil.put(commonStrings.EXCEPTION, logUtil, commonStrings.EXCEPTION, e);
            return PaintableForm.getNullPaintableForm();
        }
        }
    

        public static ScrollSelectionForm getNullScrollSelectionForm()
        {
        if (JR.same(ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM, NullUtil.getInstance().NULL_OBJECT))
        {
            ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM = ScrollSelectionForm.createForm(StringUtil.getInstance().EMPTY_STRING, new ABCustomItem[0], ItemPaintableFactory.getInstance(), 0, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return ((ScrollSelectionForm)(Object)(ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM));
        }
    

        public static ScrollSelectionForm getNullScrollSelectionFormHorizontal()
        {
        if (JR.same(ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM, NullUtil.getInstance().NULL_OBJECT))
        {
            ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM = ScrollSelectionForm.createForm(StringUtil.getInstance().EMPTY_STRING, new ABCustomItem[0], ItemPaintableFactory.getInstance(), 0, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return ((ScrollSelectionForm)(Object)(ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM));
        }
    

        public this(String title, ABCustomItem[] items, ItemPaintableFactory formPaintableFactory, int32 border, int32 adjustedExtraBorder, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(title, items, backgroundBasicColor, foregroundBasicColor)
        {
            this.jfields_ScrollSelectionForm();
        
        this.adjustedExtraBorder = adjustedExtraBorder;
        this.buttonBasicColor = foregroundBasicColor;
        this.border = border;
        this.halfBorder = (border >> 1);
        this.paintable = formPaintableFactory.getInstanceItemPaintable(this);
        }
    

        public override void init(Rectangle rectangle, FormType formType)
        {
        base.init(rectangle, formType);
        FormTypeFactory formTypeFactory = FormTypeFactory.getInstance();
        if (JR.same(formType, formTypeFactory.HORIZONTAL_FORM))
        {
            this.scrollSelectionFormFormTypeItemIndexPaintable = new ScrollSelectionFormHorizontalPaintable(this);
            this.formTypeItemIndexDx = new ScrollSelectionFormHorizontalDx(this);
        }
        else if (JR.same(formType, formTypeFactory.VERTICAL_CENTER_FORM))
        {
            this.scrollSelectionFormFormTypeItemIndexPaintable = new ScrollSelectionFormVerticalPaintable(this);
            this.formTypeItemIndexDx = new ScrollSelectionFormVericalDx(this);
        }
        else if (JR.same(formType, formTypeFactory.TEMP_HORIZONTAL_FORM))
        {
            this.scrollSelectionFormFormTypeItemIndexPaintable = new ScrollSelectionFormTempHorizontalPaintable(this);
            this.formTypeItemIndexDx = new ScrollSelectionFormTempHorizontalDx(this);
        }
        else if (JR.same(formType, formTypeFactory.NULL_FORM_TYPE))
        {
        }
        else
        {
            { JR.Throw(new JException(formTypeFactory.UNK)); return; }
        }
        }
    

        public virtual int32 paintItemHorizontal(Graphics graphics, int32 index, ABCustomItem item, int32 x, int32 y)
        {
        int32 width = item.getMinimumWidth();
        return (x + width) + this.border;
        }
    

        public virtual int32 paintItemVertical(Graphics graphics, int32 index, ABCustomItem item, int32 x, int32 y)
        {
        int32 height = item.getMinimumHeight();
        return (y + height) + this.border;
        }
    

        public virtual int32 paintItemTempHorizontal(Graphics graphics, int32 index, ABCustomItem item, int32 x, int32 y)
        {
        return 0;
        }
    

        public virtual int32 getSelectedIndexForPointHorizontalDx(int32 index, ABCustomItem item, int32 dx, int32 dy)
        {
        return dx - this.halfBorder;
        }
    

        public virtual int32 getSelectedIndexForPointVerticalDx(int32 index, ABCustomItem item, int32 dx, int32 dy)
        {
        return dx + this.getDiffX(item);
        }
    

        public virtual int32 getSelectedIndexForPointTempHorizontalDx(int32 index, ABCustomItem item, int32 dx, int32 dy)
        {
        return dx + this.getDiffX(item);
        }
    

        public override int32 append_(ABCustomItem item)
        {
        return base.append_(item);
        }
    

        public virtual ABCustomItem getSelectedItem(GPoint point)
        {
        int32 index = this.getSelectedIndexForPoint(point);
        if (index != (-1))
        {
            return this.get(index);
        }
        else
        {
            return ABCustomItem.getNullInstance();
        }
        }
    

        public virtual int32 getItemIndex(ABCustomItem item)
        {
        ABCustomItem nextItem = null;
        int32 size = this.size();
        for (int32 index = 0; index < size; index++)
        {
            nextItem = ((ABCustomItem)(Object)(this.get(index)));
            if (JR.same(nextItem, item))
            {
                return index;
            }
        }
        return -1;
        }
    

        public virtual int32 getStartIndex()
        {
        return 0;
        }
    

        public virtual int32 getSelectedIndexForPoint(GPoint point)
        {
        int32 start = this.getStartIndex();
        int32 size = this.size();
        int32 dx = this.getDx();
        int32 dy = this.getDy();
        FormTypeFactory formTypeFactory = FormTypeFactory.getInstance();
        CommonLabels commonLabels = CommonLabels.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(commonLabels.START_LABEL);
        stringBuffer.appendint(start);
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_(commonLabels.TOTAL_LABEL);
        stringBuffer.appendint(size);
        this.logUtil.putF(JR.toString(stringBuffer), this, ScrollSelectionForm.GET_SELECTED_INDEX);
        ABCustomItem item = null;
        int32 width = 0;
        int32 height = 0;
        int32 diffX = 0;
        for (int32 index = start; index < size; index++)
        {
            item = this.get(index);
            width = item.getMinimumWidth();
            height = item.getMinimumHeight();
            diffX = this.formTypeItemIndexDx.getDx(index, item, dx, dy);
            if (this.rectangleCollisionUtil.isInside(diffX, dy - this.halfBorder, (diffX + width) + this.border, ((dy + height) + this.halfBorder) + 1, point.getX(), point.getY()))
            {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_(commonLabels.ITEM_LABEL);
                stringBuffer.append_(item.getLabel());
                stringBuffer.append_(CommonSeps.getInstance().SPACE);
                stringBuffer.append_(commonLabels.INDEX_LABEL);
                stringBuffer.appendint(index);
                this.logUtil.putF(JR.toString(stringBuffer), this, ScrollSelectionForm.GET_SELECTED_INDEX);
                return index;
            }
            if (JR.same(this.formType, formTypeFactory.HORIZONTAL_FORM))
            {
                dx = (dx + width) + this.border;
                if (dx > this.rectangle.getMaxX())
                {
                    break;
                }
            }
            else if (JR.same(this.formType, formTypeFactory.VERTICAL_CENTER_FORM))
            {
                dy = (dy + height) + this.border;
                if (dy > this.rectangle.getMaxY())
                {
                    break;
                }
            }
            else if (JR.same(this.formType, formTypeFactory.NULL_FORM_TYPE))
            {
            }
            else
            {
                { JR.Throw(new JException(formTypeFactory.UNK)); return default; }
            }
        }
        return -1;
        }
    

        public virtual int32 processInputKey(int32 gameKeyCode)
        {
        FormTypeFactory formTypeFactory = FormTypeFactory.getInstance();
        if (this.size() == 0)
        {
            return -1;
        }
        int32 index = this.getSelectedIndex();
        if ((JR.same(this.formType, formTypeFactory.HORIZONTAL_FORM)) || (JR.same(this.formType, formTypeFactory.TEMP_HORIZONTAL_FORM)))
        {
            if (gameKeyCode == Canvas.RIGHT)
            {
                index++;
            }
            else if (gameKeyCode == Canvas.LEFT)
            {
                index--;
            }
        }
        else if (JR.same(this.formType, formTypeFactory.VERTICAL_CENTER_FORM))
        {
            if (gameKeyCode == Canvas.DOWN)
            {
                index++;
            }
            else if (gameKeyCode == Canvas.UP)
            {
                index--;
            }
        }
        else if (JR.same(this.formType, formTypeFactory.NULL_FORM_TYPE))
        {
        }
        else
        {
            { JR.Throw(new JException(formTypeFactory.UNK)); return default; }
        }
        int32 max = this.size() - 1;
        if (index < 0)
        {
            this.setSelectedIndex(0);
        }
        else if (index > max)
        {
            this.setSelectedIndex(max);
        }
        else
        {
            this.setSelectedIndex(index);
        }
        return -1;
        }
    

        public virtual bool isInForm(GPoint point)
        {
        if (this.rectangleCollisionUtil.isInside(this.x, this.y - this.halfBorder, this.rectangle.getMaxX() + this.border, this.rectangle.getMaxY() + this.border, point.getX(), point.getY()))
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_(StringUtil.getInstance().toString(point)).append_(ScrollSelectionForm.INSIDE_FORM)), this, ScrollSelectionForm.IS_IN_FORM);
            return true;
        }
        return false;
        }
    

        public virtual int32 paintItem(Graphics graphics, int32 index, ABCustomItem item, int32 x, int32 y)
        {
        item.paintXY(graphics, x, y);
        int32 width = item.getMinimumWidth();
        int32 height = item.getMinimumHeight();
        graphics.setColor(this.getButtonBasicColor().intValue());
        int32 adjustedBorder = 3;
        graphics.drawRect((x - this.halfBorder) - adjustedBorder, (y - this.halfBorder) - adjustedBorder, (width + this.border) + this.adjustedExtraBorder, (height + this.border) + this.adjustedExtraBorder);
        return this.scrollSelectionFormFormTypeItemIndexPaintable.paint(graphics, index, item, x, y);
        }
    

        public virtual int32 paintUnselectedItem(Graphics graphics, int32 index, ABCustomItem item, int32 x, int32 y)
        {
        graphics.setColor(this.getButtonBasicColor().intValue());
        item.paintUnselected(graphics, x, y);
        return this.scrollSelectionFormFormTypeItemIndexPaintable.paint(graphics, index, item, x, y);
        }
    

        public virtual int32 getDiffX(ABCustomItem item)
        {
        return 0;
        }
    

        public virtual int32 getDx()
        {
        return this.x;
        }
    

        public virtual int32 getDy()
        {
        return this.y;
        }
    

        public virtual void setButtonBasicColor(BasicColor buttonBasicColor)
        {
        this.buttonBasicColor = buttonBasicColor;
        }
    

        public BasicColor getButtonBasicColor()
        {
        return this.buttonBasicColor;
        }
    }
}

