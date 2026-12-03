// Generated Code Do Not Modify
namespace AllBinary
{

    public class ViewSwapper
    {
        public int32 rootViewId;
        public Activity activity;
        public int32 currentMainViewId;
        public View[] mainViewArray;
        public View[] topViewArray;
        public static View[] NULL_VIEW_ARRAY;

        static this()
        {
            ViewSwapper.NULL_VIEW_ARRAY = new View[0];
        }

        public void jfields_ViewSwapper()
        {
            this.currentMainViewId = -1;
            this.mainViewArray = ViewSwapper.NULL_VIEW_ARRAY;
            this.topViewArray = ViewSwapper.NULL_VIEW_ARRAY;
        }
    

        public this(Activity activity, int32 rootViewId)
        {
            this.jfields_ViewSwapper();
        this.activity = activity;
        this.rootViewId = rootViewId;
        }
    

        public virtual void setMainViews(View[] viewArray)
        {
        this.mainViewArray = viewArray;
        }
    

        public virtual void setTopViewArray(View[] topViewArray)
        {
        this.topViewArray = topViewArray;
        }
    

        public virtual void setMainView(int32 id)
        {
        ViewGroup viewGroup = ((ViewGroup)(Object)(this.activity.findViewById(this.rootViewId)));
        if (id != this.currentMainViewId)
        {
            for (int32 index = 0; index < ((int32)this.topViewArray.Count); index++)
            {
                viewGroup.removeView(this.topViewArray[index]);
            }
            for (int32 index = 0; index < ((int32)this.mainViewArray.Count); index++)
            {
                if (id != this.mainViewArray[index].getId())
                {
                    viewGroup.removeView(this.mainViewArray[index]);
                }
            }
            for (int32 index = 0; index < ((int32)this.mainViewArray.Count); index++)
            {
                if (id == this.mainViewArray[index].getId())
                {
                    viewGroup.addView(this.mainViewArray[index]);
                    this.currentMainViewId = id;
                }
            }
            for (int32 index = 0; index < ((int32)this.topViewArray.Count); index++)
            {
                viewGroup.addView(this.topViewArray[index]);
            }
        }
        }
    }
}

