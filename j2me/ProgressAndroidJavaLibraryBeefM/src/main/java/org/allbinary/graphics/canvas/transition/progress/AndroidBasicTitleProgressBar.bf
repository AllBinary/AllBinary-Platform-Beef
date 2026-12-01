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

    public class AndroidBasicTitleProgressBar : ProgressCanvas, DisplayChangeEventListener
    {
        public ARunnable showTitleProgressBarRunnable;
        public ARunnable dismissTitleProgressBarRunnable;
        public ARunnable titleProgressDialogPortionSetProgressRunnable;
        public ARunnable titleProgressDialogSetProgressRunnable;
        public Activity midletActivity;
        public int32 portion;
        public Image[] IMAGE;
        public Image image;
        public Animation animation;
        public const String RESOURCE = "ProgressImage";
        public static int32 background;

        public void jfields_AndroidBasicTitleProgressBar()
        {
            this.showTitleProgressBarRunnable = NullRunnable.getInstance();
            this.dismissTitleProgressBarRunnable = NullRunnable.getInstance();
            this.titleProgressDialogPortionSetProgressRunnable = NullRunnable.getInstance();
            this.titleProgressDialogSetProgressRunnable = NullRunnable.getInstance();
            this.midletActivity = AndroidUtil.NULL_ACTIVITY;
            this.portion = 0;
            this.IMAGE = new Image[4];
            this.image = NullImage.NULL_IMAGE;
            this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0);
        }
    

        public this(String title, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(title, backgroundBasicColor, foregroundBasicColor)
        {
            this.jfields_AndroidBasicTitleProgressBar();
        
        this.init();
        DisplayChangeEventHandler.getInstance().addListenerInterface(this);
        int32 size = ((int32)this.IMAGE.Count);
        for (int32 index = 0; index < size; index++)
        {
            this.IMAGE[index] = NullImage.NULL_IMAGE;
        }
        }
    

        public void init()
        {
        {
            if (AndroidBasicTitleProgressBar.background != 0)
            {
                ResourceUtil.getInstance().addResource(AndroidBasicTitleProgressBar.RESOURCE, JR.boxInteger(AndroidBasicTitleProgressBar.background));
                GameFeatureImageCacheFactory.init();
                this.image = ImageCacheFactory.getInstance().getWithKey(AndroidBasicTitleProgressBar.RESOURCE);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
        }
        }
    

        public virtual void initActivity(Activity activity)
        {
        {
            if (!JR.same(this.midletActivity, activity))
            {
                this.midletActivity = activity;
                this.showTitleProgressBarRunnable = new ShowTitleProgressBarRunnable(this.midletActivity, this);
                this.dismissTitleProgressBarRunnable = new DismissTitleProgressBarRunnable(this.midletActivity, this);
                this.titleProgressDialogSetProgressRunnable = new TitleProgressBarSetProgressRunnable(this.midletActivity, this);
                this.titleProgressDialogPortionSetProgressRunnable = new TitleProgressBarPortionSetProgressRunnable(this.midletActivity, this);
                this.loadProgressImages();
            }
            this.updateCurrent();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
        }
        }
    

        public void updateCurrent()
        {
        {
            if (!(this.isBackground()))
            {
                this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0);
            }
            else if (AndroidBasicTitleProgressBar.background != 0)
            {
                DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
                Image currentImage = null;
                if (displayInfo.isPortrait())
                {
                    currentImage = this.getImage(0);
                }
                else
                {
                    currentImage = this.getImage(2);
                }
                if (currentImage == null)
                {
                    this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0);
                }
                else
                {
                    this.animation = new ImageAnimation(currentImage, AnimationBehavior.getInstance());
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
        }
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
        {
        {
            this.loadProgressImages();
            this.updateCurrent();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.putF(JR.cat(JR.str(this.commonStrings.EXCEPTION_LABEL), JR.str(ExceptionUtil.getInstance().getStackTrace(e))), this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT);
            this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0);
        }
        }
    

        public void loadProgressImages()
        {
        {
            DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
            int32 lastWidth = displayInfo.getLastWidth();
            int32 lastHeight = displayInfo.getLastHeight();
            if (displayInfo.isPortraitWH(lastWidth, lastHeight))
            {
                this.setImages(0, lastWidth, lastHeight);
            }
            else
            {
                this.setImages(2, lastWidth, lastHeight);
            }
        }
        if (JR.jcatching)
        {
            JIllegalArgumentException e = (JIllegalArgumentException)(JR.jcaught);
            this.logUtil.putF(JR.cat("IllegalArgumentException ", JR.str(ExceptionUtil.getInstance().getStackTrace(e))), this, "loadProgressImages");
            this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.putF(JR.cat(JR.str(this.commonStrings.EXCEPTION_LABEL), JR.str(ExceptionUtil.getInstance().getStackTrace(e))), this, "loadProgressImages");
            this.animation = NullAnimationFactory.getFactoryInstance().getInstance(0);
        }
        }
    

        public virtual bool isInitialized()
        {
        if (!JR.same(this.midletActivity, AndroidUtil.NULL_ACTIVITY))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public override void start()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START_METHOD_NAME);
            base.start();
            this.midletActivity.runOnUiThread(this.showTitleProgressBarRunnable);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e);
        }
        }
    

        public override void end()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME);
            this.midletActivity.runOnUiThread(this.dismissTitleProgressBarRunnable);
            base.end();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME, e);
        }
        }
    

        public override void addEarlyPortion(int32 value, String text, int32 index)
        {
        {
            this.portion = value;
            base.addEarlyPortion(value, text, index);
            if (!JR.same(this.midletActivity, AndroidUtil.NULL_ACTIVITY))
            {
                this.midletActivity.runOnUiThread(this.titleProgressDialogPortionSetProgressRunnable);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
        }
        }
    

        public override void addPortion(int32 value, String text, int32 index)
        {
        {
            this.portion = value;
            base.addPortion(value, text, index);
            this.midletActivity.runOnUiThread(this.titleProgressDialogPortionSetProgressRunnable);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
        }
        }
    

        public override void addNormalPortion(int32 value, String text)
        {
        {
            this.portion = value;
            base.addNormalPortion(value, text);
            this.midletActivity.runOnUiThread(this.titleProgressDialogPortionSetProgressRunnable);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
        }
        }
    

        public override void setValue(int32 value)
        {
        {
            base.setValue(value);
            this.midletActivity.runOnUiThread(this.titleProgressDialogSetProgressRunnable);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "setValue", e);
        }
        }
    

        public virtual void waitUntilDisplayed()
        {
        }
    

        public void setImages(int32 index, int32 lastWidth, int32 lastHeight)
        {
        Image image = this.image;
        if (!JR.same(image, NullImage.NULL_IMAGE))
        {
            if (Features.getInstance().isFeature(MainFeatureFactory.getInstance().FULL_SCREEN))
            {
                if (JR.same(this.IMAGE[index], NullImage.NULL_IMAGE))
                {
                    this.IMAGE[index] = ImageScaleUtil.getInstance().createImage2(ImageCacheFactory.getInstance(), image, ((float)(lastWidth)), ((float)(image.getWidth())), (((float)(lastHeight))) - 20, ((float)(image.getHeight())), false);
                }
            }
            else
            {
                int32 nextIndex = index + 1;
                if (JR.same(this.IMAGE[nextIndex], NullImage.NULL_IMAGE))
                {
                    this.IMAGE[nextIndex] = ImageScaleUtil.getInstance().createImage2(ImageCacheFactory.getInstance(), image, ((float)(lastWidth)), ((float)(image.getWidth())), (((float)(lastHeight))) - 28, ((float)(image.getHeight())), false);
                }
            }
        }
        }
    

        public virtual void initOpenGL(Graphics graphics)
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
        this.image = GameFeatureImageCacheFactory.getInstance().getWithKey(AndroidBasicTitleProgressBar.RESOURCE);
        PreResourceImageUtil preResourceImageUtil = PreResourceImageUtil.getInstance();
        int32 size = ((int32)this.IMAGE.Count);
        for (int32 index = 0; index < size; index++)
        {
            if (!JR.same(this.IMAGE[index], NullImage.NULL_IMAGE))
            {
                this.IMAGE[index] = preResourceImageUtil.encapsulate(this.IMAGE[index]);
            }
        }
        this.updateCurrent();
        }
    

        public override void update(Graphics graphics)
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.UPDATE);
        this.initOpenGL(graphics);
        this.image = GameFeatureImageCacheFactory.getInstance().getWithKey(AndroidBasicTitleProgressBar.RESOURCE);
        PreResourceImageUtil preResourceImageUtil = PreResourceImageUtil.getInstance();
        int32 size = ((int32)this.IMAGE.Count);
        for (int32 index = 0; index < size; index++)
        {
            if (!JR.same(this.IMAGE[index], NullImage.NULL_IMAGE))
            {
                preResourceImageUtil.update(graphics, this.IMAGE[index]);
            }
        }
        }
    

        public Image getImage(int32 index)
        {
        Image image = NullImage.NULL_IMAGE;
        if (Features.getInstance().isFeature(MainFeatureFactory.getInstance().FULL_SCREEN))
        {
            image = this.IMAGE[index];
        }
        else
        {
            image = this.IMAGE[index + 1];
        }
        return image;
        }
    

        public override void paint2(Graphics graphics)
        {
        {
            this.animation.paintXY(graphics, 0, 20);
            base.paint2(graphics);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.PAINT, e);
        }
        }
    

        public static void setBackgroundResource(int32 background)
        {
        AndroidBasicTitleProgressBar.background = background;
        }
    

        public override void setBackground(bool background)
        {
        base.setBackground(background);
        this.updateCurrent();
        }
    

        public virtual void setPortion(int32 portion)
        {
        this.portion = portion;
        }
    

        public virtual int32 getPortion()
        {
        return this.portion;
        }
    }
}

