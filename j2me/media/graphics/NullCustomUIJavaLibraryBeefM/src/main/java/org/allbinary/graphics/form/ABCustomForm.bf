// Generated Code Do Not Modify
namespace AllBinary
{

    public class ABCustomForm : CustomScreen
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;

        public void jfields_ABCustomForm()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(String title, ABCustomItem[] items, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
        {
            this.jfields_ABCustomForm();
        }
    

        public virtual ABCustomItem[] getAllitems()
        {
        return new ABCustomItem[0];
        }
    

        public virtual int32 size()
        {
        return 0;
        }
    

        public virtual void setSelectedIndex(int32 index)
        {
        }
    

        public virtual int32 getSelectedIndex()
        {
        return 0;
        }
    

        public virtual void deleteAll()
        {
        }
    

        public virtual void delete_(int32 itemNum)
        {
        }
    

        public virtual int32 append_(ABCustomItem item)
        {
        return -1;
        }
    

        public virtual void insert(int32 itemNum, ABCustomItem item)
        {
        }
    

        public virtual void set(int32 itemNum, ABCustomItem item)
        {
        }
    

        public virtual ABCustomItem get(int32 itemNum)
        {
        return ABCustomItem.getNullInstance();
        }
    

        public virtual int32 getWidth()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void paint(Graphics graphics)
        {
        }
    

        public virtual String getTitle()
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    }
}

