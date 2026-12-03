// Generated Code Do Not Modify
namespace AllBinary
{

    public class PaintableForm : ABCustomForm
    {
        public CanvasStrings canvasStrings;
        public Rectangle rectangle;
        public int32 x;
        public int32 y;
        public FormType formType;
        public static Object NULL_PAINTABLE_FORM;

        static this()
        {
            PaintableForm.NULL_PAINTABLE_FORM = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_PaintableForm()
        {
            this.canvasStrings = CanvasStrings.getInstance();
            this.rectangle = RectangleFactory.SINGLETON;
            this.formType = FormTypeFactory.getInstance().NULL_FORM_TYPE;
        }
    

        public static PaintableForm getNullPaintableForm()
        {
        if (JR.same(PaintableForm.NULL_PAINTABLE_FORM, NullUtil.getInstance().NULL_OBJECT))
        {
            PaintableForm.NULL_PAINTABLE_FORM = new PaintableForm(StringUtil.getInstance().EMPTY_STRING, new ABCustomItem[0], BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE);
        }
        return ((PaintableForm)(Object)(PaintableForm.NULL_PAINTABLE_FORM));
        }
    

        public this(String title, ABCustomItem[] items, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(title, items, backgroundBasicColor, foregroundBasicColor)
        {
            this.jfields_PaintableForm();
        
        this.setSelectedIndex(0);
        }
    

        public virtual void init(Rectangle rectangle, FormType formType)
        {
        this.rectangle = rectangle;
        GPoint point = this.rectangle.getPoint();
        this.x = point.getX();
        this.y = point.getY();
        this.formType = formType;
        }
    

        public override int32 getWidth()
        {
        return this.rectangle.getWidth();
        }
    }
}

