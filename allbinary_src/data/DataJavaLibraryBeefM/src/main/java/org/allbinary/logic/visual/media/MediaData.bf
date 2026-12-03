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

    public class MediaData
    {
        public String name;
        public String type;
        public String extension_;
        public static HashMap hashMap;

        static this()
        {
            MediaData.hashMap = StdUtil.getInstance().createHashMap();
        }
    

        public this(String a_Name)
        {
        this.name = a_Name;
        this.extension_ = JR.cat(".", JR.str(this.name));
        this.type = MediaTypeData.getInstance().NOT_RESIZABLE_MEDIA;
        MediaData.hashMap.put(a_Name, this);
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual String getType()
        {
        return this.type;
        }
    

        public virtual String getExtension()
        {
        return this.extension_;
        }
    

        public virtual bool isConvertableTo(MediaData mediaData)
        {
        if ((JR.same(this, MediaDataFactory.getInstance().GIF)) && (JR.same(mediaData, MediaDataFactory.getInstance().JPG)))
        {
            return true;
        }
        return false;
        }
    

        public override String toString()
        {
        return this.getName();
        }
    

        public static MediaData get(String a_Name)
        {
        MediaData mediaData = ((MediaData)(Object)(MediaData.hashMap.get(a_Name)));
        if (mediaData != null)
        {
            return mediaData;
        }
        else
        {
            { JR.Throw(new JException("No Such MediaData")); return default; }
        }
        }
    

        public static MediaData getDefault()
        {
        return MediaDataFactory.getInstance().JPG;
        }
    

        public static HashMap toHashMap()
        {
        return MediaData.hashMap;
        }
    }
}

