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
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ABSystemWrapper systemWrapper;
        public TsUtil tsUtil;
        public static ImageCache NULL_IMAGE_CACHE;

        static this()
        {
            ImageCache.NULL_IMAGE_CACHE = new ImageCache();
        }

        public void jfields_ImageCache()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.systemWrapper = ABSystemWrapper.getInstance();
            this.tsUtil = TsUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_ImageCache();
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
            if (foundIndex == (-1))
            {
                foundIndex = this.nextIndex;
                this.widths[this.nextIndex] = width;
                this.heights[this.nextIndex] = height;
                this.nextIndex++;
            }
            this.listOfList[foundIndex].add(image);
        }
        return image;
        }
    

        public virtual Image get(Object key)
        {
        ResourceUtil resourceUtil = ResourceUtil.getInstance();
        Object resourceId = resourceUtil.getResourceId(((String)(Object)(key)));
        Image image = this.getImage(resourceId);
        if (JR.same(image, NullImage.NULL_IMAGE))
        {
            InputStream inputStream = null;
            {
                this.logUtil.putF(Memory.getInfo(), this, this.commonStrings.GET);
                image = this.createImage(key, inputStream);
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put("Exception: Trying Again After GC", this, this.commonStrings.GET, e);
                this.logUtil.putF(JR.toString(new StringMaker().append_("InputStream: ").append_(JR.toString(inputStream))), this, this.commonStrings.GET);
                this.tsUtil.gc();
                this.tsUtil.gc();
                this.logUtil.putF(Memory.getInfo(), this, this.commonStrings.GET);
                Thread.sleep(100);
                image = this.createImage(key, inputStream);
            }
            this.hashtable.put(resourceId, image);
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
    

        public virtual Image createImage(Object key, InputStream inputStream)
        {
        return Image.createImageLater(((String)(Object)(key)), -1, -1);
        }
    

        public virtual bool isLazy()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

