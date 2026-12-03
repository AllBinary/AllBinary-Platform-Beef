// Generated Code Do Not Modify
namespace AllBinary
{

    public class ApplicationConfiguration
    {
        public LogUtil logUtil;
        public bool fullscreen;
        public bool showTitleBar;
        public bool progressBarView;
        public static Object instance;

        static this()
        {
            ApplicationConfiguration.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_ApplicationConfiguration()
        {
            this.logUtil = LogUtil.getInstance();
            this.fullscreen = true;
            this.showTitleBar = false;
            this.progressBarView = false;
        }
    

        public static ApplicationConfiguration getInstance()
        {
        if (JR.same(ApplicationConfiguration.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            ApplicationConfiguration.instance = new ApplicationConfiguration();
        }
        return ((ApplicationConfiguration)(Object)(ApplicationConfiguration.instance));
        }
    

        public this()
        {
            this.jfields_ApplicationConfiguration();
        {
            this.read();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
        }
    

        public void read()
        {
        this.setFullscreen(true);
        this.setProgressBarView(false);
        this.setShowTitleBar(false);
        this.logUtil.putF(JR.cat("Read Configuration: ", JR.str(JR.toString(this))), this, "read");
        }
    

        public virtual void write()
        {
        }
    

        public virtual void update(Feature gameFeature)
        {
        if (JR.same(gameFeature, MainFeatureFactory.getInstance().FULL_SCREEN))
        {
            Features features = Features.getInstance();
            if (features.isFeature(gameFeature))
            {
                if (!(this.isFullscreen()))
                {
                    this.setFullscreen(true);
                    this.write();
                }
            }
            else
            {
                if (this.isFullscreen())
                {
                    this.setFullscreen(false);
                    this.write();
                }
            }
        }
        }
    

        public virtual void setFullscreen(bool fullscreen)
        {
        this.fullscreen = fullscreen;
        }
    

        public virtual bool isFullscreen()
        {
        return this.fullscreen;
        }
    

        public virtual void setShowTitleBar(bool showTitleBar)
        {
        this.showTitleBar = showTitleBar;
        }
    

        public virtual bool isShowTitleBar()
        {
        return this.showTitleBar;
        }
    

        public virtual void setProgressBarView(bool progressBarView)
        {
        this.progressBarView = progressBarView;
        }
    

        public virtual bool isProgressBarView()
        {
        return this.progressBarView;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("isFullscreen: ");
        stringBuffer.appendboolean(this.isFullscreen());
        stringBuffer.append_(" isProgressBarView: ");
        stringBuffer.appendboolean(this.isProgressBarView());
        stringBuffer.append_(" isShowTitleBar: ");
        stringBuffer.appendboolean(this.isShowTitleBar());
        return JR.toString(stringBuffer);
        }
    }
}

