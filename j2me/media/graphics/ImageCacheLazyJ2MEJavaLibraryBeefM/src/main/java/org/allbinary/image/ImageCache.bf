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

    public class ImageCache : ImageCacheBase
    {
        public TsUtil tsUtil;
        public BaseImageLoadingProcessor concurrentImageLoadingProcessor;
        public CommonStrings commonStrings;
        public CommonSeps commonSeps;
        public ResourceUtil resourceUtil;
        public GameGlobalsFactory gameGlobalsFactory;
        public GDResources gdResources;
        public BasicArrayList loadNowList;
        public BasicArrayList loadSoonList;
        public BasicArrayList loadList;
        public BasicArrayList loadAfterList;
        public SynchObject lock;
        public bool firstTime;
        public int32 totalLoaded;
        public bool progressEnded;
        public bool hasAnyLazyAnimationFactories;
        public Processor processor;
        public Processor endProcessor;
        public String LOAD_IMAGE_FOR_ANIMATION;
        public static ImageCache NULL_IMAGE_CACHE;

        static this()
        {
            ImageCache.NULL_IMAGE_CACHE = new ImageCache();
        }

        public void jfields_ImageCache()
        {
            this.tsUtil = TsUtil.getInstance();
            this.concurrentImageLoadingProcessor = new ConcurrentImageLoadingProcessor(this);
            this.commonStrings = CommonStrings.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.resourceUtil = ResourceUtil.getInstance();
            this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
            this.gdResources = GDResources.getInstance();
            this.loadNowList = new BasicArrayListD();
            this.loadSoonList = new BasicArrayListD();
            this.loadList = new BasicArrayListD();
            this.loadAfterList = new BasicArrayListD();
            this.lock = new SynchObject();
            this.firstTime = true;
            this.totalLoaded = 0;
            this.progressEnded = false;
            this.hasAnyLazyAnimationFactories = false;
            this.processor = new FirstProcessor();
            this.endProcessor = Processor.getInstance();
            this.LOAD_IMAGE_FOR_ANIMATION = "Load Image Animation";
        }
    

        public this()
        {
            this.jfields_ImageCache();
        }
    

        public virtual void firstProcess()
        {
        LogUtil logUtil = LogUtil.getInstance();
        bool isHTML = J2MEUtil.isHTML();
        if (isHTML)
        {
            this.processor = Processor.getInstance();
            this.endProcessor = new HTMLEndProcessor();
        }
        else
        {
            this.processor = new NotHTMLProcessor();
            this.endProcessor = new NotHTMLEndProcessor();
            {
                this.runTask();
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                logUtil.putF(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME);
            }
        }
        }
    

        public virtual void addListener(Object renderer)
        {
        }
    

        public virtual void waitForLoadNow()
        {
        if (this.firstTime)
        {
            ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            AllBinaryGameCanvas abCanvas = ((AllBinaryGameCanvas)(Object)(abToGBUtil.abCanvas));
            while ((this.loadNowList.isEmpty() && ((!(abCanvas.isInitialized())) || (abCanvas.isInitialized() && this.hasAnyLazyAnimationFactories))) && (!(this.progressEnded)))
            {
                Thread.sleep(120);
            }
            this.firstTime = false;
        }
        }
    

        public virtual void loadImageForAnimation()
        {
        LazyImageRotationAnimation lazyImageRotationAnimation = null;
        {
            if (this.loadNowList.isEmpty())
            {
                this.endProcessor.process();
                if (this.loadSoonList.isEmpty())
                {
                    if (this.loadAfterList.isEmpty())
                    {
                        if (this.firstTime)
                        {
                        }
                        else if (this.gameGlobalsFactory.newCanvas)
                        {
                        }
                        else
                        {
                            this.loadNextImage();
                        }
                        return;
                    }
                    else
                    {
                        lazyImageRotationAnimation = ((LazyImageRotationAnimation)(Object)(this.loadAfterList.get(0)));
                        if (this.loadImageForLazyAnimation(lazyImageRotationAnimation))
                        {
                            this.loadAfterList.remove(lazyImageRotationAnimation);
                        }
                    }
                }
                else
                {
                    lazyImageRotationAnimation = ((LazyImageRotationAnimation)(Object)(this.loadSoonList.get(0)));
                    if (this.loadImageForLazyAnimation(lazyImageRotationAnimation))
                    {
                        this.loadSoonList.remove(lazyImageRotationAnimation);
                    }
                }
                return;
            }
            lazyImageRotationAnimation = ((LazyImageRotationAnimation)(Object)(this.loadNowList.get(0)));
        }
        if (this.loadImageForLazyAnimation(lazyImageRotationAnimation))
        {
            {
                this.loadNowList.remove(lazyImageRotationAnimation);
            }
            if (lazyImageRotationAnimation.layoutIndex != 0)
            {
                BasicArrayList list = this.getAssociated(lazyImageRotationAnimation);
                {
                    int32 size = list.size();
                    if (size > 0)
                    {
                        this.loadSoonList.addAllList(list);
                    }
                }
            }
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            bool isHTML = J2MEUtil.isHTML();
            if (this.loadNowList.isEmpty() && ((!(isHTML)) || this.firstTime))
            {
                progressCanvas.endFromInitialLazyLoadingComplete();
            }
            else
            {
                if ((this.totalLoaded % 10) == 0)
                {
                    progressCanvas.addNormalPortion(1, this.LOAD_IMAGE_FOR_ANIMATION);
                }
            }
        }
        }
    

        public virtual void loadImages()
        {
        while ((!(this.loadList.isEmpty())) || (!(this.loadNowList.isEmpty())))
        {
            this.loadImageForAnimations();
            this.loadNextImage();
        }
        }
    

        public virtual void loadImageForAnimations()
        {
        while (!(this.loadNowList.isEmpty()))
        {
            this.loadImageForAnimation();
        }
        }
    

        public virtual void loadRemainingAnimations()
        {
        while ((!(this.loadAfterList.isEmpty())) || (!(this.loadNowList.isEmpty())))
        {
            while (!(this.loadNowList.isEmpty()))
            {
                this.loadImageForAnimation();
            }
            LazyImageRotationAnimation lazyImageRotationAnimation = null;
            {
                if (!(this.loadAfterList.isEmpty()))
                {
                    lazyImageRotationAnimation = ((LazyImageRotationAnimation)(Object)(this.loadAfterList.removeAt(0)));
                }
            }
            if (lazyImageRotationAnimation != null)
            {
                this.loadImageForLazyAnimation(lazyImageRotationAnimation);
            }
        }
        }
    

        public bool loadImageForLazyAnimation(LazyImageRotationAnimation lazyImageRotationAnimation)
        {
        Image image = lazyImageRotationAnimation.animationInterfaceFactoryInterface.getImage();
        if (this.loadImage(image))
        {
            lazyImageRotationAnimation.setRealAnimation();
            return true;
        }
        return false;
        }
    

        public void loadNextImage()
        {
        Image image = null;
        {
            if (this.loadList.size() == 0)
            {
                return;
            }
            image = ((Image)(Object)(this.loadList.removeAt(0)));
        }
        this.loadImage(image);
        }
    

        public bool loadImage(Image image)
        {
        if (image.isReady())
        {
            return true;
        }
        else
        {
            if (image.getImage() != null)
            {
                if (image.setReady())
                {
                    if (image.isReady())
                    {
                        this.totalLoaded++;
                        return true;
                    }
                }
            }
            else
            {
                String key = image.getName();
                Image image2 = this.creatImage(key);
                if (image2.isReady())
                {
                    this.init(image, image2);
                    return true;
                }
                else
                {
                    image.setImage(image2.getImage());
                }
            }
        }
        return false;
        }
    

        public virtual void init(Image image, Image image2)
        {
        image.init(image2.getImage());
        }
    

        public virtual Image creatImage(String key)
        {
        InputStream inputStream = this.resourceUtil.getResourceAsStream(key);
        Image image = ImageFactory.getInstance().createImageFromInputStream(inputStream);
        image.setName(key);
        return image;
        }
    

        public override Image get(String caller, int32 width, int32 height)
        {
        int32 foundIndex = this.getIndexWH(width, height);
        Image image = this.getFromAvailable(foundIndex, width, height);
        if (JR.same(image, NullImage.NULL_IMAGE))
        {
            this.volume += (width * height);
            if (this.volume > 32000)
            {
                this.tsUtil.gc();
                this.volume = 0;
            }
            image = this.createImage(caller, width, height);
            if (this.nextIndex > (((int32)this.widths.Count) - 1))
            {
                if (foundIndex == (-1))
                {
                    foundIndex = this.nextIndex;
                    this.widths[this.nextIndex] = width;
                    this.heights[this.nextIndex] = height;
                    this.nextIndex++;
                }
                this.listOfList[foundIndex].add(image);
            }
        }
        return image;
        }
    

        public override Image getWithKey(Object key)
        {
        Image image = this.getImage(key);
        if (JR.same(image, NullImage.NULL_IMAGE))
        {
            InputStream inputStream = null;
            {
                image = this.createImageFromInputStream(key, inputStream);
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put("Exception: Trying Again After GC", this, this.commonStrings.GET, e);
                this.logUtil.putF(JR.toString(new StringMaker().append_("InputStream: ").append_(StringUtil.getInstance().toString(inputStream))), this, this.commonStrings.GET);
                this.tsUtil.gc();
                this.tsUtil.gc();
                this.logUtil.putF(Memory.getInfo(), this, this.commonStrings.GET);
                Thread.sleep(100);
                image = this.createImageFromInputStream(key, inputStream);
            }
            this.hashtable.put(key, image);
        }
        return image;
        }
    

        public virtual int32 getIndex(Object key)
        {
        GDResources gdResources = GDResources.getInstance();
        String[] resourceStringArray = gdResources.resourceStringArray;
        int32 size = ((int32)resourceStringArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            if (JR.same(resourceStringArray[index], key))
            {
                return index;
            }
        }
        this.logUtil.putF(JR.toString(new StringMaker().append_("unable to find key: ").append_(StringUtil.getInstance().toString(key))), this, this.commonStrings.RUN);
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public override Image createImageFromInputStream(Object key, InputStream inputStream)
        {
        GDLazyResources gdLazyResources = GDLazyResources.getInstance();
        String[] resourceStringArray = gdLazyResources.requiredResourcesBeforeLoadingArray;
        int32 size = ((int32)resourceStringArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            if (JR.same(key, resourceStringArray[index]))
            {
                return this.creatImage(((String)(Object)(key)));
            }
        }
        this.runTask();
        int32 index = this.getIndex(key);
        int32 width = gdLazyResources.imageResourceWidthArray[index];
        int32 height = gdLazyResources.imageResourceHeightArray[index];
        Image image = this.createImageLater(((String)(Object)(key)), width, height);
        {
            this.loadList.add(image);
        }
        return image;
        }
    

        public virtual Image createImageLater(String key, int32 width, int32 height)
        {
        return Image.createImageLater(key, width, height);
        }
    

        public virtual BasicArrayList getAssociated(LazyImageRotationAnimation lazyImageRotationAnimation)
        {
        BasicArrayList list = new BasicArrayListD();
        {
            LazyImageRotationAnimation lazyImageRotationAnimation2 = null;
            int32 size = this.loadAfterList.size();
            for (int32 index = 0; index < size; index++)
            {
                lazyImageRotationAnimation2 = ((LazyImageRotationAnimation)(Object)(this.loadAfterList.get(index)));
                if (lazyImageRotationAnimation2.instanceId == lazyImageRotationAnimation.instanceId)
                {
                    list.add(lazyImageRotationAnimation2);
                }
            }
            int32 size2 = list.size();
            for (int32 index = 0; index < size2; index++)
            {
                this.loadAfterList.remove(list.get(index));
            }
        }
        return list;
        }
    

        public virtual void add(LazyImageRotationAnimation lazyImageRotationAnimation)
        {
        {
            this.loadAfterList.add(lazyImageRotationAnimation);
        }
        }
    

        public virtual void insertFirst(LazyImageRotationAnimation lazyImageRotationAnimation)
        {
        if (this.loadNowList.contains(lazyImageRotationAnimation))
        {
        }
        else
        {
            {
                this.loadNowList.add(lazyImageRotationAnimation);
                this.loadAfterList.remove(lazyImageRotationAnimation);
            }
        }
        this.runTask();
        }
    

        public virtual void progressEnded()
        {
        this.progressEnded = true;
        }
    

        public virtual void runTask()
        {
        this.processor.process();
        }
    

        public override void initProgress()
        {
        if (this.firstTime)
        {
            this.firstTime = false;
        }
        }
    

        public virtual bool isLazy()
        {
        return true;
        }
    }

    public class NotHTMLProcessor : Processor
    {

        public this()
        {
        }
        

        public virtual void process()
        {
            this.concurrentImageLoadingProcessor.runTask();
        }
    }

    public class NotHTMLEndProcessor : Processor
    {

        public this()
        {
        }
        

        public virtual void process()
        {
            ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            progressCanvas.endIfPaintedSinceStart();
        }
    }

    public class HTMLEndProcessor : Processor
    {

        public this()
        {
        }
        

        public virtual void process()
        {
            int32 size = this.gdResources.currentLayoutRequiredTotal;
            if (size == 0)
            {
                ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
                progressCanvas.endIfPaintedSinceStart();
            }
            else if (this.totalLoaded > (size / 12))
            {
                ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
                progressCanvas.endIfPaintedSinceStart();
                this.endProcessor = new NotHTMLEndProcessor();
            }
        }
    }

    public class FirstProcessor : Processor
    {

        public this()
        {
        }
        

        public virtual void process()
        {
            this.firstProcess();
        }
    }
}

