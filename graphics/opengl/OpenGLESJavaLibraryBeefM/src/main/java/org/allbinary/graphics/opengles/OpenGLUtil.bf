// Generated Code Do Not Modify
namespace AllBinary
{

    public class OpenGLUtil
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public RendererStrings renderStrings;
        public CanvasStrings canvasStrings;
        public DisplayInfoSingleton displayInfoSingleton;
        public PreResourceImageUtil preResourceImageUtil;
        public SynchObject lockObject;
        public SynchObject anyType;
        public BasicArrayList list;
        public BasicArrayList runnableList;
        public bool created;
        public bool surfaceCreatedAndInitialized;
        public static OpenGLUtil instance;

        static this()
        {
            OpenGLUtil.instance = new OpenGLUtil();
        }

        public this()
        {
            this.jfields_OpenGLUtil();
        }

        public void jfields_OpenGLUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.renderStrings = RendererStrings.getInstance();
            this.canvasStrings = CanvasStrings.getInstance();
            this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
            this.preResourceImageUtil = PreResourceImageUtil.getInstance();
            this.lockObject = new SynchObject();
            this.anyType = new SynchObject();
            this.list = new BasicArrayListD();
            this.runnableList = new BasicArrayListD();
            this.created = false;
            this.surfaceCreatedAndInitialized = false;
        }
    

        public static OpenGLUtil getInstance()
        {
        return OpenGLUtil.instance;
        }
    

        public virtual void onSurfaceCreated(GL10 gl)
        {
        {
            if (!(this.created))
            {
                this.created = true;
                PreLogUtil.put(JR.cat(JR.str(CommonLabels.getInstance().START_LABEL), JR.str(JR.toString(OpenGLCapabilities.getInstance()))), this, this.renderStrings.ON_SURFACE_CREATED);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
        }
        }
    

        public virtual void onSurfaceCreated(GL10 gl, LoadTextures loadTextures)
        {
        {
            loadTextures.load(gl);
            OpenGLLogUtil.getInstance().logError(gl);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
        }
        }
    

        public virtual void onSurfaceChanged(GL10 gl, OpenGLESGraphics graphics)
        {
        if (!(this.surfaceCreatedAndInitialized))
        {
            graphics.init();
            this.surfaceCreatedAndInitialized = true;
        }
        graphics.update();
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.update(graphics);
        (((OpenGLImageCache)(Object)(OpenGLImageCacheFactory.getInstance()))).update(gl);
        this.processRunnables();
        this.set(gl);
        }
    

        public virtual Image addImage(Image image)
        {
        Image encapsulateImage = this.preResourceImageUtil.encapsulate(image);
        if (!JR.same(encapsulateImage, image))
        {
            {
                this.list.add(encapsulateImage);
            }
            return encapsulateImage;
        }
        return image;
        }
    

        public virtual void clear()
        {
        {
            this.list.clear();
        }
        }
    

        public virtual void addRunnable(Runnable runnable)
        {
        {
            if (!(this.runnableList.contains(runnable)))
            {
                this.runnableList.add(runnable);
                this.displayInfoSingleton.add(this.canvasStrings.SCALED_IMAGES);
            }
        }
        }
    

        public void processRunnables()
        {
        {
            Runnable runnable = null;
            int32 size = this.runnableList.size();
            for (int32 index = 0; index < size; index++)
            {
                runnable = ((Runnable)(Object)(this.runnableList.get(index)));
                runnable.run();
            }
            this.runnableList.clear();
        }
        }
    

        public void set(GL10 gl)
        {
        int32 size = this.list.size();
        OpenGLESImage image = null;
        for (int32 index2 = 0; index2 < size; index2++)
        {
            image = ((OpenGLESImage)(Object)(this.list.get(index2)));
            image.set(gl);
        }
        }
    }
}

