// Generated Code Do Not Modify
namespace AllBinary
{

    public class MultipleScrollSelectionHorizontalForm : ScrollSelectionForm, UpdateMyFontInterface
    {
        public Paintable rectPaintable;
        public ItemIndexPaintable multipleScrollSelectionHorizontalFormTypeItemIndexPaintable;
        public int32 backgroundColor;
        public MyFontProcessor myFontProcessor;
        public bool logged;
        public int32 fontHeight;

        public void jfields_MultipleScrollSelectionHorizontalForm()
        {
            this.rectPaintable = NullPaintable.getInstance();
            this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = ItemIndexPaintable.getInstance();
            this.backgroundColor = BasicColorFactory.getInstance().TRANSPARENT_GREY.intValue();
            this.myFontProcessor = new UpdateMyFontProcessor(this);
            this.logged = false;
            this.fontHeight = 0;
        }
    

        public static ScrollSelectionForm createForm(String title, ABCustomItem[] items, Rectangle rectangle, FormType formType, int32 border, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
        {
        ScrollSelectionForm scrollSelectionForm = new MultipleScrollSelectionHorizontalForm(title, items, ItemPaintableFactory.getInstance(), border, backgroundBasicColor, foregroundBasicColor);
        scrollSelectionForm.init(rectangle, formType);
        return scrollSelectionForm;
        }
    

        public this(String title, ABCustomItem[] items, ItemPaintableFactory formPaintableFactory, int32 border, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(title, items, formPaintableFactory, border, 3, backgroundBasicColor, foregroundBasicColor)
        {
            this.jfields_MultipleScrollSelectionHorizontalForm();
        
        if (J2MEUtil.isJ2ME() || J2MEUtil.isHTML())
        {
        }
        else
        {
            this.rectPaintable = new MultipleScrollSelectionFormRectPaintable(this);
        }
        }
    

        public virtual void fillRect(Graphics graphics)
        {
        graphics.setColor(this.backgroundColor);
        graphics.fillRect(this.x, this.y, this.rectangle.getWidth(), this.rectangle.getHeight());
        }
    

        public override void init(Rectangle rectangle, FormType formType)
        {
        base.init(rectangle, formType);
        FormTypeFactory formTypeFactory = FormTypeFactory.getInstance();
        if (JR.same(formType, formTypeFactory.HORIZONTAL_FORM))
        {
            this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = new MultipleScrollSelectionFormHorizontalPaintable(this);
        }
        else if (JR.same(formType, formTypeFactory.VERTICAL_CENTER_FORM))
        {
            this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = new MultipleScrollSelectionFormVerticalPaintable(this);
        }
        else if (JR.same(formType, formTypeFactory.NULL_FORM_TYPE))
        {
        }
        else
        {
            { JR.Throw(new JException(formTypeFactory.UNK)); return; }
        }
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public virtual int32 paintHorizontal(Graphics graphics, int32 index, ABCustomItem item, int32 dx, int32 dy)
        {
            var dx = dx;
        int32 dx2 = this.paintItem(graphics, index, item, dx, dy) + this.border;
        this.paintable.paint(graphics, index, dx, dy);
        dx = dx2;
        return dx;
        }
    

        public virtual int32 paintVertical(Graphics graphics, int32 index, ABCustomItem item, int32 dx, int32 dy)
        {
        this.paintItem(graphics, index, item, dx, dy);
        this.paintable.paint(graphics, index, dx, dy);
        return dx;
        }
    

        public override int32 getStartIndex()
        {
        return this.getSelectedIndex();
        }
    

        public override void paint(Graphics graphics)
        {
        {
            this.myFontProcessor.process(graphics);
            int32 start = this.getStartIndex();
            int32 size = this.size();
            int32 dx = this.x;
            int32 dy = this.y;
            this.rectPaintable.paint(graphics);
            graphics.drawString(this.getTitle(), this.x, this.y - this.fontHeight, 0);
            ABCustomItem item = null;
            for (int32 index = start; index < size; index++)
            {
                item = this.get(index);
                if (dx >= this.rectangle.getMaxX())
                {
                    if (this.logged)
                    {
                    }
                    else
                    {
                        this.logged = true;
                        PreLogUtil.put(JR.toString(new StringMaker().append_("painting beyond maxx: ").appendint(this.rectangle.getMaxX())), this, this.canvasStrings.PAINT);
                    }
                }
                dx = this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable.paint(graphics, index, item, dx, dy);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.PAINT);
        }
        }
    }
}

