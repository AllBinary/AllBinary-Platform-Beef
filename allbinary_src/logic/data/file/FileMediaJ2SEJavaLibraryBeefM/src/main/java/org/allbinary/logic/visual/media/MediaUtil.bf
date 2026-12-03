// Generated Code Do Not Modify
namespace AllBinary
{

    public class MediaUtil
    {
        public LogUtil logUtil;
        public static MediaUtil instance;

        static this()
        {
            MediaUtil.instance = new MediaUtil();
        }

        public void jfields_MediaUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static MediaUtil getInstance()
        {
        return MediaUtil.instance;
        }
    

        public this()
        {
            this.jfields_MediaUtil();
        }
    

        public virtual void saveImageFile(AbFile originalImageFile, String newImageFileName, String category, MediaData mediaData, int32 newWidth, int32 newHeight)
        {
        if ((originalImageFile == null) || (!(originalImageFile.isFile())))
        {
            { JR.Throw(new JException("Original Image File Does Not Exist.")); return; }
        }
        BufferedImage bufferedImage = ImageIOUtil.read(originalImageFile);
        if (bufferedImage == null)
        {
            { JR.Throw(new JException("Unable to find ImageReader for this file.")); return; }
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            HashMap hashMap = this.getImageBufferPropertyHashMap(bufferedImage);
            this.logUtil.putF(JR.cat("Image Properties: ", JR.str(JR.toString(hashMap))), this, "saveImageFile()");
        }
        AbFile imageFile = AbFile.createAbFile(JR.cat(JR.str(category), JR.str(newImageFileName)));
        imageFile.createNewFile();
        ImageUtil imageUtil = ImageUtil.getInstance();
        BufferedImage newBufferedImage = imageUtil.createBufferedImageForSave(bufferedImage, newWidth, newHeight);
        bool isWritten = ImageIOUtil.write(((RenderedImage)(Object)(newBufferedImage)), mediaData.getName(), imageFile);
        if (!(isWritten))
        {
            { JR.Throw(new JException("Unable to write.")); return; }
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            CommonLabels commonLabels = CommonLabels.getInstance();
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Get Path: ");
            stringBuffer.append_(originalImageFile.getPath());
            stringBuffer.append_("\nNewImageFileName: ");
            stringBuffer.append_(newImageFileName);
            stringBuffer.append_("\nCategory: ");
            stringBuffer.append_(category);
            stringBuffer.append_("\nSave File Type: ");
            stringBuffer.append_(mediaData.getName());
            stringBuffer.append_("\nNew").append_(commonLabels.WIDTH_LABEL);
            stringBuffer.appendint(newWidth);
            stringBuffer.append_("\nNew").append_(commonLabels.HEIGHT_LABEL);
            stringBuffer.appendint(newHeight);
            stringBuffer.append_("\nFile Length: ");
            stringBuffer.appendlong(originalImageFile.length());
            stringBuffer.append_("\nNew File Length: ");
            stringBuffer.appendlong(imageFile.length());
            this.logUtil.putF(JR.toString(stringBuffer), this, "saveImageFile()");
        }
        }
    

        public static HashMap getImageBufferPropertyHashMap(BufferedImage bufferedImage)
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        String[] propertyStringArray = bufferedImage.getPropertyNames();
        if (propertyStringArray != null)
        {
            for (int32 index = 0; index < ((int32)propertyStringArray.Count); index++)
            {
                Object propertyObject = bufferedImage.getProperty(propertyStringArray[index]);
                hashMap.put(propertyStringArray[index], JR.toString(propertyObject));
            }
        }
        return hashMap;
        }
    }
}

