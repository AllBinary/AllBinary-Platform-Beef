// Generated Code Do Not Modify
namespace AllBinary
{

    public class MediaIOUtil
    {
        public static MediaIOUtil instance;

        static this()
        {
            MediaIOUtil.instance = new MediaIOUtil();
        }

        public this()
        {
        }
    

        public static MediaIOUtil getInstance()
        {
        return MediaIOUtil.instance;
        }
    

        public virtual String[] getReaderFormatNames()
        {
        return ImageIO.getReaderFormatNames();
        }
    

        public virtual String[] getWriterFormatNames()
        {
        return ImageIO.getWriterFormatNames();
        }
    }
}

