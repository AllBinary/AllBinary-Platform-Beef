// Generated Code Do Not Modify
namespace AllBinary
{

    public class ApplicationConfiguration
    {
        public LogUtil logUtil;
        public bool fullscreen;
        public bool showTitleBar;
        public bool progressBarView;
        public String FILE;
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
            this.FILE = "ReloadConfiguration.dat";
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
            if (FileFactory.getInstance().isFile(this.FILE))
            {
                this.read();
            }
            else
            {
                this.write();
            }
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
        FileStreamFactory fileInputStreamFactory = FileStreamFactory.getInstance();
        InputStream fileInputStream = fileInputStreamFactory.getFileInputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE);
        AbDataInputStream dataInputStream = new AbDataInputStream(fileInputStream);
        int32 fullScreen = dataInputStream.readInt();
        if (fullScreen == 0)
        {
            this.setFullscreen(false);
        }
        else if (fullScreen == 1)
        {
            this.setFullscreen(true);
        }
        else
        {
            { JR.Throw(new JException("Invalid FullScreen ActivityConfiguration")); return; }
        }
        int32 progressBarView = dataInputStream.readInt();
        if (progressBarView == 0)
        {
            this.setProgressBarView(false);
        }
        else if (progressBarView == 1)
        {
            this.setProgressBarView(true);
        }
        else
        {
            { JR.Throw(new JException("Invalid ProgressBarView ActivityConfiguration")); return; }
        }
        int32 showTitleBar = dataInputStream.readInt();
        if (showTitleBar == 0)
        {
            this.setShowTitleBar(false);
        }
        else if (showTitleBar == 1)
        {
            this.setShowTitleBar(true);
        }
        else
        {
            { JR.Throw(new JException("Invalid ShowTitleBar ActivityConfiguration")); return; }
        }
        this.logUtil.putF(JR.cat("Read Configuration: ", JR.str(JR.toString(this))), this, "read");
        }
    

        public virtual void write()
        {
        Closeable closeable = NullCloseable.NULL_CLOSEABLE;
        {
            defer
            {
            StreamUtil.getInstance().close(closeable);
            }
            this.logUtil.putF(JR.cat("Write Configuration: ", JR.str(JR.toString(this))), this, "write");
            FileStreamFactory fileInputStreamFactory = FileStreamFactory.getInstance();
            OutputStream fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE);
            AbDataOutputStream dataOutputStream = new AbDataOutputStream(fileOutputStream);
            closeable = dataOutputStream;
            if (this.isFullscreen())
            {
                dataOutputStream.writeInt(1);
            }
            else
            {
                dataOutputStream.writeInt(0);
            }
            if (this.isProgressBarView())
            {
                dataOutputStream.writeInt(1);
            }
            else
            {
                dataOutputStream.writeInt(0);
            }
            if (this.isShowTitleBar())
            {
                dataOutputStream.writeInt(1);
            }
            else
            {
                dataOutputStream.writeInt(0);
            }
            dataOutputStream.flush();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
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

