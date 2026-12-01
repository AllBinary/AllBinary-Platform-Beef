// Generated Code Do Not Modify
namespace AllBinary
{

    public class ImageIOUtil
    {

        public this()
        {
        }
    

        public static BufferedImage read(AbFile file)
        {
        return ImageIO.read(AbFileNativeUtil.get(file));
        }
    

        public static bool write(RenderedImage renderedImage, String name, AbFile file)
        {
        return ImageIO.write(renderedImage, name, AbFileNativeUtil.get(file));
        }
    }
}

