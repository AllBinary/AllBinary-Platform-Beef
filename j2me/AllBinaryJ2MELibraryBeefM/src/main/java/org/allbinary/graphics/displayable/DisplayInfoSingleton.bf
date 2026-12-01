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

    public class DisplayInfoSingleton
    {
        public LogUtil logUtil;
        public CommonLabels commonLabels;
        public CommonSeps commonSeps;
        public CommonStrings commonStrings;
        public String ORIENTATION;
        public String ADJUSTING_FOR_SCALING_IN_PORTRAIT;
        public String ADJUSTING_FOR_SCALING_IN_LANDSCAPE;
        public int32[] last;
        public int32[] lastHalf;
        public int32[] full;
        public int32 top;
        public int32 left;
        public int32 xOffset;
        public int32 yOffset;
        public float scaleLargestTo;
        public int32 WIDTH;
        public int32 HEIGHT;
        public int32 CUSTOM_WIDTH;
        public int32 CUSTOM_HEIGHT;
        public BaseScalable scalableListener;
        public float displayRatio;
        public float ratio;
        public String SET_LAST_SIZE_METHOD_NAME;
        public String FULL_WIDTH;
        public String FULL_HEIGHT;
        public String LAST_WIDTH;
        public String LAST_HEIGHT;
        public String PORTRAIT;
        public String LANDSCAPE;
        public DisplayChangeEvent displayChangeEvent;
        public String FIRE_METHOD_NAME;
        public String REASON;
        public String UPDATE_FROM_ORIENTATION_CHANGE;
        public BasicArrayList list;
        public String DISPLAY_INFO;
        public String FULL;
        public String LAST;
        public String LAST_HALF;
        public static DisplayInfoSingleton SINGLETON;

        static this()
        {
            DisplayInfoSingleton.SINGLETON = new DisplayInfoSingleton();
        }

        public void jfields_DisplayInfoSingleton()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonLabels = CommonLabels.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.ORIENTATION = "ORIENTATION";
            this.ADJUSTING_FOR_SCALING_IN_PORTRAIT = "Adjusting for Scaling in portrait display ratio: ";
            this.ADJUSTING_FOR_SCALING_IN_LANDSCAPE = "Adjusting for Scaling in landscape display ratio: ";
            this.last = new int32[4];
            this.lastHalf = new int32[4];
            this.full = new int32[4];
            this.WIDTH = 0;
            this.HEIGHT = 1;
            this.CUSTOM_WIDTH = 2;
            this.CUSTOM_HEIGHT = 3;
            this.scalableListener = new BaseScalable();
            this.ratio = 1.0f;
            this.SET_LAST_SIZE_METHOD_NAME = "setLastSize";
            this.FULL_WIDTH = " FullWidth: ";
            this.FULL_HEIGHT = " FullHeight: ";
            this.LAST_WIDTH = "LastWidth: ";
            this.LAST_HEIGHT = " LastHeight: ";
            this.PORTRAIT = "Portrait";
            this.LANDSCAPE = "Landscape";
            this.displayChangeEvent = new DisplayChangeEvent(this);
            this.FIRE_METHOD_NAME = "fire";
            this.REASON = "reason: ";
            this.UPDATE_FROM_ORIENTATION_CHANGE = "Updating from Orientation Change ";
            this.list = new BasicArrayListD();
            this.DISPLAY_INFO = "Display Info: ";
            this.FULL = "full";
            this.LAST = "last";
            this.LAST_HALF = "lastHalf";
        }
    

        public static DisplayInfoSingleton getInstance()
        {
        return DisplayInfoSingleton.SINGLETON;
        }
    

        public this()
        {
            this.jfields_DisplayInfoSingleton();
        int32 size = ((int32)this.last.Count);
        for (int32 index = 0; index < size; index++)
        {
            this.last[index] = 0;
            this.lastHalf[index] = 0;
            this.full[index] = 0;
        }
        if (AndroidUtil.isAndroid())
        {
            this.scaleLargestTo = ((float)(640));
        }
        else
        {
            this.scaleLargestTo = ((float)(1080));
        }
        }
    

        public virtual int32[] getLastHalf()
        {
        return this.lastHalf;
        }
    

        public virtual int32[] getLast()
        {
        return this.last;
        }
    

        public virtual int32[] getFull()
        {
        return this.full;
        }
    

        public virtual float getScaleLargestTo()
        {
        return this.scaleLargestTo;
        }
    

        public virtual void setScaleLargestTo(int32 scaleLargestTo)
        {
        this.scaleLargestTo = ((float)(scaleLargestTo));
        }
    

        public virtual void setLastSize(int32 aLastWidth, int32 aLastHeight, String reason)
        {
        if ((this.full[this.WIDTH] != aLastWidth) || (this.full[this.HEIGHT] != aLastHeight))
        {
            this.setLastSizeForce(aLastWidth, aLastHeight, reason);
        }
        }
    

        public void setLastSizeForce(int32 aLastWidth, int32 aLastHeight, String reason)
        {
            var aLastWidth = aLastWidth;
            var aLastHeight = aLastHeight;
        StringMaker stringMaker = new StringMaker();
        this.logUtil.putF(JR.toString(stringMaker.append_(CommonLabels.getInstance().START_LABEL).append_(reason)), this, this.SET_LAST_SIZE_METHOD_NAME);
        int32 aFullWidth = aLastWidth;
        int32 aFullHeight = aLastHeight;
        stringMaker.delete_(0, stringMaker.length());
        this.logUtil.putF(JR.toString(stringMaker.append_(this.FULL_WIDTH).appendint(aFullWidth).append_(this.FULL_HEIGHT).appendint(aFullHeight).append_(JR.toString(this))), this, this.SET_LAST_SIZE_METHOD_NAME);
        GenericOperatingSystem operatingSystemInterface = OperatingSystemFactory.getInstance().getOperatingSystemInstance();
        if (operatingSystemInterface.isOverScan())
        {
            aLastWidth = (aLastWidth * operatingSystemInterface.getOverScanXPercent()) / 100;
            aLastHeight = (aLastHeight * operatingSystemInterface.getOverScanYPercent()) / 100;
        }
        if (operatingSystemInterface.isScalable())
        {
            if (this.isPortraitWH(aLastWidth, aLastHeight))
            {
                if (aLastHeight > this.scaleLargestTo)
                {
                    this.displayRatio = this.scaleLargestTo / aLastHeight;
                    this.ratio = aLastHeight / this.scaleLargestTo;
                    stringMaker.delete_(0, stringMaker.length());
                    this.logUtil.putF(JR.toString(stringMaker.append_(this.ADJUSTING_FOR_SCALING_IN_PORTRAIT).appendfloat(this.displayRatio)), this, this.SET_LAST_SIZE_METHOD_NAME);
                    aLastWidth = JR.d2i((aLastWidth * this.displayRatio));
                    aLastHeight = JR.d2i((aLastHeight * this.displayRatio));
                    this.scalableListener.scale(this.ratio);
                }
                else
                {
                    this.ratio = 1.0f;
                    this.scalableListener.scale(this.ratio);
                }
            }
            else
            {
                if (aLastWidth > this.scaleLargestTo)
                {
                    this.displayRatio = this.scaleLargestTo / aLastWidth;
                    this.ratio = aLastWidth / this.scaleLargestTo;
                    stringMaker.delete_(0, stringMaker.length());
                    this.logUtil.putF(JR.toString(stringMaker.append_(this.ADJUSTING_FOR_SCALING_IN_LANDSCAPE).appendfloat(this.displayRatio)), this, this.SET_LAST_SIZE_METHOD_NAME);
                    aLastWidth = JR.d2i((aLastWidth * this.displayRatio));
                    aLastHeight = JR.d2i((aLastHeight * this.displayRatio));
                    this.scalableListener.scale(this.ratio);
                }
                else
                {
                    this.ratio = 1.0f;
                    this.scalableListener.scale(this.ratio);
                }
            }
        }
        stringMaker.delete_(0, stringMaker.length());
        this.logUtil.putF(JR.toString(stringMaker.append_(this.LAST_WIDTH).appendint(aLastWidth).append_(this.LAST_HEIGHT).appendint(aLastHeight)), this, this.SET_LAST_SIZE_METHOD_NAME);
        this.xOffset = aFullWidth - aLastWidth;
        this.yOffset = aFullHeight - aLastHeight;
        this.left = this.scalableListener.getLeft(this.xOffset);
        this.top = this.scalableListener.getTop(this.yOffset);
        this.full[this.WIDTH] = aFullWidth;
        this.full[this.HEIGHT] = aFullHeight;
        this.last[this.WIDTH] = aLastWidth;
        this.lastHalf[this.WIDTH] = (this.last[this.WIDTH] >> 1);
        this.last[this.HEIGHT] = aLastHeight;
        this.lastHalf[this.HEIGHT] = (this.last[this.HEIGHT] >> 1);
        SWTJOGLProcessor.getInstance().setCustom(aLastWidth, aLastHeight, this.ratio);
        this.add(this.SET_LAST_SIZE_METHOD_NAME);
        }
    

        public virtual bool isPortraitWH(int32 lastWidth, int32 lastHeight)
        {
        if (lastHeight > lastWidth)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual bool isPortrait()
        {
        return this.isPortraitWH(this.last[this.WIDTH], this.last[this.HEIGHT]);
        }
    

        public virtual void add(String reason)
        {
        StringMaker stringMaker = new StringMaker();
        this.logUtil.putF(JR.toString(stringMaker.append_(this.REASON).append_(reason)), this, this.FIRE_METHOD_NAME);
        stringMaker.delete_(0, stringMaker.length());
        this.logUtil.putF(this.toStringAppend(stringMaker), this, this.FIRE_METHOD_NAME);
        this.list.add(reason);
        }
    

        public virtual void process()
        {
        {
            if (this.list.size() > 0)
            {
                this.processForced();
            }
            this.list.clear();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, this.FIRE_METHOD_NAME, e);
        }
        }
    

        public virtual void processForced()
        {
        {
            SWTJOGLProcessor swtJOGLProcessor = SWTJOGLProcessor.getInstance();
            swtJOGLProcessor.clear();
            DisplayChangeEventHandler.getInstance().fireEvent(this.displayChangeEvent);
            LastDisplayChangeEventHandler.getInstance().fireEvent(this.displayChangeEvent);
            swtJOGLProcessor.onSurfaceChanged();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, this.FIRE_METHOD_NAME, e);
        }
        }
    

        public virtual void update(Displayable displayable, String reason)
        {
        int32 aLastWidth = displayable.getWidth();
        int32 aLastHeight = displayable.getHeight();
        int32 aFullWidth = aLastWidth;
        int32 aFullHeight = aLastHeight;
        StringMaker stringMaker = new StringMaker();
        this.logUtil.putF(JR.toString(stringMaker.append_(CommonLabels.getInstance().START_LABEL).append_(reason).append_(this.LAST_WIDTH).appendint(aLastWidth).append_(this.LAST_HEIGHT).appendint(aLastHeight).append_(this.commonSeps.SPACE).append_(JR.toString(this))), this, this.commonStrings.UPDATE);
        if ((aLastWidth > 0) && (aLastHeight > 0))
        {
            Features features = Features.getInstance();
            OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
            if (((!(features.isDefault(openGLFeatureFactory.OPENGL))) || (this.last[this.WIDTH] != aLastWidth)) || (this.last[this.HEIGHT] != aLastHeight))
            {
                stringMaker.delete_(0, stringMaker.length());
                this.logUtil.putF(JR.toString(stringMaker.append_(this.UPDATE_FROM_ORIENTATION_CHANGE)), this, this.commonStrings.UPDATE);
                GenericOperatingSystem operatingSystemInterface = OperatingSystemFactory.getInstance().getOperatingSystemInstance();
                if (operatingSystemInterface.isOverScan())
                {
                    aLastWidth = (aLastWidth * operatingSystemInterface.getOverScanXPercent()) / 100;
                    aLastHeight = (aLastHeight * operatingSystemInterface.getOverScanYPercent()) / 100;
                }
                if (operatingSystemInterface.isScalable())
                {
                    if (this.isPortraitWH(aLastWidth, aLastHeight))
                    {
                        if (aLastHeight > this.scaleLargestTo)
                        {
                            this.displayRatio = this.scaleLargestTo / aLastHeight;
                            this.ratio = aLastHeight / this.scaleLargestTo;
                            stringMaker.delete_(0, stringMaker.length());
                            this.logUtil.putF(JR.toString(stringMaker.append_(this.ADJUSTING_FOR_SCALING_IN_PORTRAIT).appendfloat(this.displayRatio)), this, this.commonStrings.UPDATE);
                            aLastWidth = JR.d2i((aLastWidth * this.displayRatio));
                            aLastHeight = JR.d2i((aLastHeight * this.displayRatio));
                            this.scalableListener.scale(this.ratio);
                        }
                        else
                        {
                            this.ratio = 1.0f;
                            this.scalableListener.scale(this.ratio);
                        }
                    }
                    else
                    {
                        if (aLastWidth > this.scaleLargestTo)
                        {
                            this.displayRatio = this.scaleLargestTo / aLastWidth;
                            this.ratio = aLastWidth / this.scaleLargestTo;
                            stringMaker.delete_(0, stringMaker.length());
                            this.logUtil.putF(JR.toString(stringMaker.append_(this.ADJUSTING_FOR_SCALING_IN_LANDSCAPE).appendfloat(this.displayRatio)), this, this.commonStrings.UPDATE);
                            aLastWidth = JR.d2i((aLastWidth * this.displayRatio));
                            aLastHeight = JR.d2i((aLastHeight * this.displayRatio));
                            this.scalableListener.scale(this.ratio);
                        }
                        else
                        {
                            this.ratio = 1.0f;
                            this.scalableListener.scale(this.ratio);
                        }
                    }
                }
                stringMaker.delete_(0, stringMaker.length());
                this.logUtil.putF(JR.toString(stringMaker.append_(this.UPDATE_FROM_ORIENTATION_CHANGE).append_(this.LAST_WIDTH).appendint(aLastWidth).append_(this.LAST_HEIGHT).appendint(aLastHeight)), this, this.commonStrings.UPDATE);
                this.xOffset = aFullWidth - aLastWidth;
                this.yOffset = aFullHeight - aLastHeight;
                this.left = this.scalableListener.getLeft(this.xOffset);
                this.top = this.scalableListener.getTop(this.yOffset);
                this.full[this.WIDTH] = aFullWidth;
                this.full[this.HEIGHT] = aFullHeight;
                this.last[this.WIDTH] = aLastWidth;
                this.lastHalf[this.WIDTH] = (this.last[this.WIDTH] >> 1);
                this.last[this.HEIGHT] = aLastHeight;
                this.lastHalf[this.HEIGHT] = (this.last[this.HEIGHT] >> 1);
                SWTJOGLProcessor.getInstance().setCustom(aLastWidth, aLastHeight, this.ratio);
                this.add(this.commonStrings.UPDATE);
            }
        }
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        return this.toStringAppend(stringBuffer);
        }
    

        public virtual String toStringAppend(StringMaker stringBuffer)
        {
        stringBuffer.append_(this.DISPLAY_INFO);
        stringBuffer.append_(this.FULL);
        stringBuffer.append_(this.commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.full[this.WIDTH]);
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(this.FULL);
        stringBuffer.append_(this.commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.full[this.HEIGHT]);
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(this.LAST);
        stringBuffer.append_(this.commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.last[this.WIDTH]);
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(this.LAST);
        stringBuffer.append_(this.commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.last[this.HEIGHT]);
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(this.LAST_HALF);
        stringBuffer.append_(this.commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(this.lastHalf[this.WIDTH]);
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(this.LAST_HALF);
        stringBuffer.append_(this.commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(this.lastHalf[this.HEIGHT]);
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(((this.isPortrait()) ? (this.PORTRAIT) : (this.LANDSCAPE)));
        return JR.toString(stringBuffer);
        }
    

        public virtual int32 getTop()
        {
        return this.top;
        }
    

        public virtual int32 getLeft()
        {
        return this.left;
        }
    

        public virtual int32 getLastWidth()
        {
        return this.last[this.WIDTH];
        }
    

        public virtual int32 getLastHeight()
        {
        return this.last[this.HEIGHT];
        }
    

        public virtual int32 getLastHalfWidth()
        {
        return this.lastHalf[this.WIDTH];
        }
    

        public virtual int32 getLastHalfHeight()
        {
        return this.lastHalf[this.HEIGHT];
        }
    

        public virtual int32 getCustomLastWidth()
        {
        return this.last[this.CUSTOM_WIDTH];
        }
    

        public virtual int32 getCustomLastHeight()
        {
        return this.last[this.CUSTOM_HEIGHT];
        }
    

        public virtual int32 getRawLastWidth()
        {
        return this.last[this.WIDTH];
        }
    

        public virtual int32 getRawLastHeight()
        {
        return this.last[this.HEIGHT];
        }
    

        public virtual void setCustom(int32 width, int32 height)
        {
        this.last[this.CUSTOM_WIDTH] = width;
        this.lastHalf[this.CUSTOM_WIDTH] = (this.last[this.CUSTOM_WIDTH] >> 1);
        this.last[this.CUSTOM_HEIGHT] = height;
        this.lastHalf[this.CUSTOM_HEIGHT] = (this.last[this.CUSTOM_HEIGHT] >> 1);
        }
    

        public virtual void setScalableListener(BaseScalable scalableListener)
        {
        this.scalableListener = scalableListener;
        }
    

        public virtual ScalableListener getScalableListener()
        {
        return this.scalableListener;
        }
    

        public virtual float getRatio()
        {
        return this.ratio;
        }
    

        public virtual float getDisplayRatio()
        {
        return this.displayRatio;
        }
    

        public virtual void setOffset(int32 left, int32 top)
        {
        this.left = left;
        }
    

        public virtual int32 getxOffset()
        {
        return this.xOffset;
        }
    

        public virtual int32 getyOffset()
        {
        return this.yOffset;
        }
    }
}

