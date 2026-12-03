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

    public class UploadMediaSingleton
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public HashMap readerFileTypesHashMap;
        public HashMap writerFileTypesHashMap;
        public static UploadMediaSingleton uploadMedia;

        public void jfields_UploadMediaSingleton()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_UploadMediaSingleton();
        this.readerFileTypesHashMap = StdUtil.getInstance().createHashMap();
        this.writerFileTypesHashMap = StdUtil.getInstance().createHashMap();
        HashMap hashMap = MediaData.toHashMap();
        Set set = hashMap.keySet();
        Object[] mediaDataNameArray = set.toArray();
        int32 size = ((int32)mediaDataNameArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            String mediaDataName = ((String)(Object)(mediaDataNameArray[index]));
            MediaData mediaData = ((MediaData)(Object)(hashMap.get(mediaDataName)));
            this.readerFileTypesHashMap.put(mediaData.getName(), mediaData.getType());
        }
        MediaIOUtil mediaIOUtil = MediaIOUtil.getInstance();
        String RESIZABLE_MEDIA = MediaTypeData.getInstance().RESIZABLE_MEDIA;
        String[] readerFileTypes = mediaIOUtil.getReaderFormatNames();
        for (int32 index = 0; index < ((int32)readerFileTypes.Count); index++)
        {
            this.readerFileTypesHashMap.put(readerFileTypes[index], RESIZABLE_MEDIA);
        }
        String[] writerFileTypes = mediaIOUtil.getWriterFormatNames();
        for (int32 index = 0; index < ((int32)writerFileTypes.Count); index++)
        {
            this.writerFileTypesHashMap.put(writerFileTypes[index], RESIZABLE_MEDIA);
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Supported Media Readers: ");
            stringBuffer.append_(JR.toString(this.readerFileTypesHashMap));
            stringBuffer.append_(" Writers: ");
            stringBuffer.append_(JR.toString(this.writerFileTypesHashMap));
            this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public static UploadMediaSingleton getInstance()
        {
        if (UploadMediaSingleton.uploadMedia == null)
        {
            UploadMediaSingleton.uploadMedia = new UploadMediaSingleton();
        }
        return UploadMediaSingleton.uploadMedia;
        }
    

        public virtual bool isReaderSupported(String mediaFileType)
        {
        return this.readerFileTypesHashMap.containsKey(mediaFileType);
        }
    

        public virtual bool isWriterSupported(String mediaFileType)
        {
        return this.readerFileTypesHashMap.containsKey(mediaFileType);
        }
    

        public virtual bool isSupported(String mediaFileType)
        {
        return this.isReaderSupported(mediaFileType) && this.isWriterSupported(mediaFileType);
        }
    

        public virtual bool isMedia(String mediaFileType, String aMediaType)
        {
        return this.isReaderMedia(mediaFileType, aMediaType) && this.isWriterMedia(mediaFileType, aMediaType);
        }
    

        public virtual bool isReaderMedia(String mediaFileType, String aMediaType)
        {
        return this.isMedia(mediaFileType, aMediaType, this.readerFileTypesHashMap);
        }
    

        public virtual bool isWriterMedia(String mediaFileType, String aMediaType)
        {
        return this.isMedia(mediaFileType, aMediaType, this.writerFileTypesHashMap);
        }
    

        public bool isMedia(String mediaFileType, String aMediaType, HashMap hashMap)
        {
        if (hashMap.containsKey(mediaFileType))
        {
            String mediaType = ((String)(Object)(hashMap.get(mediaFileType)));
            if (JString.compareTo(mediaType, aMediaType) == 0)
            {
                return true;
            }
            else
            {
                return false;
            }
        }
        else
        {
            return false;
        }
        }
    }
}

