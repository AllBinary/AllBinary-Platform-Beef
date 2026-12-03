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

    public class ImageCacheBase
    {
        public LogUtil logUtil;
        public ImageFactory imageFactory;
        public ABHashtable hashtable;
        public int32 SIZE;
        public int32[] widths;
        public int32[] heights;
        public BasicArrayList[] listOfList;
        public BasicArrayList[] availableListOfList;
        public int32 volume;
        public int32 nextIndex;

        public void jfields_ImageCacheBase()
        {
            this.logUtil = LogUtil.getInstance();
            this.imageFactory = ImageFactory.getInstance();
            this.hashtable = StdUtil.getInstance().createHashtable();
            this.SIZE = 128;
            this.widths = new int32[this.SIZE];
            this.heights = new int32[this.SIZE];
            this.listOfList = new BasicArrayList[this.SIZE];
            this.availableListOfList = new BasicArrayList[this.SIZE];
            this.volume = 0;
            this.nextIndex = 0;
        }
    

        public this()
        {
            this.jfields_ImageCacheBase();
        for (int32 index = ((int32)this.listOfList.Count) - 1; index >= 0; index--)
        {
            this.listOfList[index] = new BasicArrayListD();
        }
        for (int32 index = ((int32)this.availableListOfList.Count) - 1; index >= 0; index--)
        {
            this.availableListOfList[index] = new BasicArrayListD();
        }
        }
    

        public virtual Image getImage(Object resourceId)
        {
        Object imageCanBeNull = this.hashtable.get(resourceId);
        if (imageCanBeNull == null)
        {
            return NullImage.NULL_IMAGE;
        }
        return ((Image)(Object)(imageCanBeNull));
        }
    

        public virtual void releaseAll()
        {
        for (int32 index = ((int32)this.listOfList.Count) - 1; index >= 0; index--)
        {
            this.availableListOfList[index].clear();
            this.availableListOfList[index].addAllList(this.listOfList[index]);
        }
        this.logUtil.putF(JR.toString(new StringMaker().append_("ImageCache: ").append_(JR.toString(this))), this, "releaseAll");
        }
    

        public virtual int32 getIndexWH(int32 width, int32 height)
        {
        int32 foundIndex = -1;
        int32 size = ((int32)this.widths.Count);
        for (int32 index = 0; index < size; index++)
        {
            if ((this.widths[index] == width) && (this.heights[index] == height))
            {
                foundIndex = index;
                return foundIndex;
            }
        }
        return foundIndex;
        }
    

        public virtual Image getFromAvailable(int32 foundIndex, int32 width, int32 height)
        {
        if (foundIndex != (-1))
        {
            if (this.availableListOfList[foundIndex].size() > 0)
            {
                BasicArrayList list = this.availableListOfList[foundIndex];
                return ((Image)(Object)(list.removeAt(list.size() - 1)));
            }
        }
        return NullImage.NULL_IMAGE;
        }
    

        public virtual Image get(String caller, int32 width, int32 height)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual Image getWithKey(Object key)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual Image createImage(String caller, int32 width, int32 height)
        {
        return this.imageFactory.createImage(caller, width, height);
        }
    

        public virtual Image createImageFromInputStream(Object key, InputStream inputStream)
        {
        return this.imageFactory.createImageFromInputStream(key, inputStream);
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        for (int32 index = this.nextIndex - 1; index >= 0; index--)
        {
            int32 width = this.widths[index];
            int32 height = this.heights[index];
            int32 total = this.listOfList[index].size();
            int32 totalAvailable = this.availableListOfList[index].size();
            stringBuffer.append_(" w: ");
            stringBuffer.appendint(width);
            stringBuffer.append_(" h: ");
            stringBuffer.appendint(height);
            stringBuffer.append_(CommonSeps.getInstance().SPACE);
            stringBuffer.append_(CommonLabels.getInstance().TOTAL_LABEL);
            stringBuffer.appendint(total);
            stringBuffer.append_(" available: ");
            stringBuffer.appendint(totalAvailable);
        }
        return JR.toString(stringBuffer);
        }
    

        public virtual ABHashtable getHashtableP()
        {
        return this.hashtable;
        }
    

        public virtual void init(Image image)
        {
        }
    

        public virtual void initProgress()
        {
        }
    }
}

