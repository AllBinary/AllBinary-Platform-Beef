// Generated Code Do Not Modify
namespace AllBinary
{

    public class SwtOpenGLESImageBridge
    {
    

        public this()
        {
        }
    

        public static Image addImage(OpenGLUtil util, Image image)
        {
        return util.addImage(image);
        }
    

        public static bool isCustomScaling(OpenGLESImageExclusionUtil util, Image image)
        {
        return util.isCustomScaling(image);
        }
    

        public static OpenGLESImage getOpenGLESImage(Image image)
        {
        return ((OpenGLESImage)(Object)(image));
        }
    

        public static Image getBitmapImage(OpenGLESImage image)
        {
        return image.openGLBitmap.getImage();
        }
    

        public static Image asImage(OpenGLESImage image)
        {
        return image;
        }
    }
}

