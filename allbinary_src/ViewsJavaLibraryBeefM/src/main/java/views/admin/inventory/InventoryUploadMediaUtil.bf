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

    public class InventoryUploadMediaUtil
    {
        public LogUtil logUtil;
        public MediaUtil mediaUtil;
        public int32 LARGEWIDTH;
        public int32 LARGEHEIGHT;
        public int32 MEDIUMWIDTH;
        public int32 MEDIUMHEIGHT;
        public int32 SMALLWIDTH;
        public int32 SMALLHEIGHT;
        public String SMALL;
        public String MEDIUM;
        public String LARGE;
        public StoreFrontInterface storeFrontInterface;
        public ItemInterface itemInterface;

        public void jfields_InventoryUploadMediaUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.mediaUtil = MediaUtil.getInstance();
            this.LARGEWIDTH = 1024;
            this.LARGEHEIGHT = 1024;
            this.MEDIUMWIDTH = 256;
            this.MEDIUMHEIGHT = 256;
            this.SMALLWIDTH = 128;
            this.SMALLHEIGHT = 128;
            this.SMALL = "Small";
            this.MEDIUM = "Medium";
            this.LARGE = "Large";
        }
    

        public this(StoreFrontInterface storeFrontInterface, ItemInterface itemInterface)
        {
            this.jfields_InventoryUploadMediaUtil();
        this.storeFrontInterface = storeFrontInterface;
        this.itemInterface = itemInterface;
        }
    

        public virtual ItemInterface saveFiles(int8[] byteArray, String fileName, MediaData mediaData)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
        {
            this.logUtil.putF(JR.cat("Start FileName: ", JR.str(fileName)), this, "saveFiles()");
        }
        if (StringValidationUtil.getInstance().isEmpty(fileName))
        {
            { JR.Throw(new JException("Image File Name Was Null")); return default; }
        }
        FileUtil fileUtil = FileUtil.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(URLGLOBALS.getWebappPath());
        stringBuffer.append_(this.storeFrontInterface.getCurrentHostNamePath());
        stringBuffer.append_(this.itemInterface.getCategory());
        String fullPath = JR.toString(stringBuffer);
        AbFile imageDirectoryFile = AbFile.createAbFile(fullPath);
        if (!(imageDirectoryFile.isDirectory()))
        {
            { JR.Throw(new JException("Unable to save file to non existant directory")); return default; }
        }
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(fullPath);
        stringBuffer.append_(fileName);
        stringBuffer.append_(AbPathData.getInstance().EXTENSION_SEP);
        stringBuffer.append_(mediaData.getName());
        AbFile originalImageFile = AbFile.createAbFile(JR.toString(stringBuffer));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
        {
            this.logUtil.putF(JR.cat("Saving Original Image: ", JR.str(originalImageFile)), this, "saveFiles()");
        }
        originalImageFile.createNewFile();
        fileUtil.write(new ByteArrayInputStream(byteArray), originalImageFile);
        UploadMediaSingleton uploadMedia = UploadMediaSingleton.getInstance();
        bool isMediaSupported = uploadMedia.isWriterSupported(mediaData.getName()) || uploadMedia.isReaderSupported(mediaData.getName());
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
        {
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_("Is Image Type: ");
            stringBuffer.append_(mediaData.getName());
            stringBuffer.append_(" supported: ");
            stringBuffer.appendboolean(isMediaSupported);
            this.logUtil.putF(JR.toString(stringBuffer), this, "saveFiles()");
        }
        MediaData defaultMediaData = MediaData.getDefault();
        this.setFileNames(fileName);
        if (isMediaSupported)
        {
            bool isMediaResizable = uploadMedia.isWriterMedia(mediaData.getName(), MediaTypeData.getInstance().RESIZABLE_MEDIA);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
            {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_("Is ");
                stringBuffer.append_(JR.toString(mediaData));
                stringBuffer.append_(" Image Resize Supported:");
                stringBuffer.appendboolean(uploadMedia.isSupported(mediaData.getName()));
                stringBuffer.append_(" WriterMedia: ");
                stringBuffer.appendboolean(isMediaResizable);
                this.logUtil.putF(JR.toString(stringBuffer), this, "saveFiles()");
            }
            if (isMediaResizable)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
                {
                    this.logUtil.putF(JR.cat("Saving Small Image: ", JR.str(this.itemInterface.getSmallImage())), this, "saveFiles()");
                }
                this.mediaUtil.saveImageFile(originalImageFile, this.itemInterface.getSmallImage(), fullPath, mediaData, this.SMALLWIDTH, this.SMALLHEIGHT);
                this.mediaUtil.saveImageFile(originalImageFile, this.itemInterface.getMediumImage(), fullPath, mediaData, this.MEDIUMWIDTH, this.MEDIUMHEIGHT);
                this.mediaUtil.saveImageFile(originalImageFile, this.itemInterface.getLargeImage(), fullPath, mediaData, this.LARGEWIDTH, this.LARGEHEIGHT);
            }
            else
            {
                bool isConvertable = mediaData.isConvertableTo(defaultMediaData);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
                {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append_("Converting: ");
                    stringBuffer.append_(defaultMediaData.getName());
                    stringBuffer.append_(" into ");
                    stringBuffer.append_(mediaData.getName());
                    stringBuffer.append_(" if Convertable is it: ");
                    stringBuffer.appendboolean(isConvertable);
                    this.logUtil.putF(JR.toString(stringBuffer), this, "saveFiles()");
                }
                if (isConvertable)
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
                    {
                        this.logUtil.putF(JR.cat("Saving Small Image: ", JR.str(this.itemInterface.getSmallImage())), this, "saveFiles()");
                    }
                    this.mediaUtil.saveImageFile(originalImageFile, this.itemInterface.getSmallImage(), fullPath, defaultMediaData, this.SMALLWIDTH, this.SMALLHEIGHT);
                    this.mediaUtil.saveImageFile(originalImageFile, this.itemInterface.getMediumImage(), fullPath, defaultMediaData, this.MEDIUMWIDTH, this.MEDIUMHEIGHT);
                    this.mediaUtil.saveImageFile(originalImageFile, this.itemInterface.getLargeImage(), fullPath, defaultMediaData, this.LARGEWIDTH, this.LARGEHEIGHT);
                }
                else
                {
                    AbFile smallImageFile = AbFile.createAbFile(this.itemInterface.getSmallImage());
                    smallImageFile.createNewFile();
                    fileUtil.write(new ByteArrayInputStream(byteArray), smallImageFile);
                    AbFile mediumImageFile = AbFile.createAbFile(this.itemInterface.getMediumImage());
                    smallImageFile.createNewFile();
                    fileUtil.write(new ByteArrayInputStream(byteArray), mediumImageFile);
                    AbFile largeImageFile = AbFile.createAbFile(this.itemInterface.getSmallImage());
                    largeImageFile.createNewFile();
                    fileUtil.write(new ByteArrayInputStream(byteArray), largeImageFile);
                }
            }
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.END, this, "saveFiles()");
        }
        return this.itemInterface;
        }
    

        public void setFileNames(String fileName)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.itemInterface.getId());
        stringBuffer.append_(AbPathData.getInstance().EXTENSION_SEP);
        stringBuffer.append_(MediaData.getDefault().getName());
        String END = JR.toString(stringBuffer);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(fileName);
        stringBuffer.append_(this.SMALL);
        stringBuffer.append_(END);
        String newImageFileName = JR.toString(stringBuffer);
        this.itemInterface.setSmallImage(newImageFileName);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(fileName);
        stringBuffer.append_(this.MEDIUM);
        stringBuffer.append_(END);
        newImageFileName = JR.toString(stringBuffer);
        this.itemInterface.setMediumImage(newImageFileName);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(fileName);
        stringBuffer.append_(this.LARGE);
        stringBuffer.append_(END);
        newImageFileName = JR.toString(stringBuffer);
        this.itemInterface.setLargeImage(newImageFileName);
        }
    }
}

