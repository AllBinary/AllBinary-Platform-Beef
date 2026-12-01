// Generated Code Do Not Modify
namespace AllBinary
{

    public class BufferedImageUtil2
    {
        public ImageUtil imageUtil;
        public static BufferedImageUtil2 instance;

        static this()
        {
            BufferedImageUtil2.instance = new BufferedImageUtil2();
        }

        public this()
        {
            this.jfields_BufferedImageUtil2();
        }

        public void jfields_BufferedImageUtil2()
        {
            this.imageUtil = ImageUtil.getInstance();
        }
    

        public static BufferedImageUtil2 getInstance()
        {
        return BufferedImageUtil2.instance;
        }
    

        public virtual BufferedImage createSpriteImage(BufferedImage[] bufferedImageArray)
        {
        int32 columns = ((int32)bufferedImageArray.Count);
        int32 max = columns;
        int32 rows = 0;
        if (((int32)bufferedImageArray.Count) < columns)
        {
            columns = ((int32)bufferedImageArray.Count);
        }
        rows = (((int32)bufferedImageArray.Count) / columns);
        if ((((int32)bufferedImageArray.Count) % columns) != 0)
        {
            rows++;
        }
        BufferedImage bufferedImage = this.imageUtil.create(bufferedImageArray[0].getWidth(null) * columns, bufferedImageArray[0].getHeight(null) * rows);
        Graphics2D g = bufferedImage.createGraphics();
        int32 columnIndex = 0;
        int32 rowIndex = 0;
        for (int32 index = 0; index < ((int32)bufferedImageArray.Count); index++)
        {
            if (((index / max) != 0) && ((index % max) == 0))
            {
                rowIndex++;
                columnIndex = 0;
            }
            g.drawImage(bufferedImageArray[index], bufferedImageArray[index].getWidth(null) * columnIndex, bufferedImageArray[index].getHeight(null) * rowIndex, bufferedImageArray[index].getWidth(null), bufferedImageArray[index].getHeight(null), null);
            columnIndex++;
        }
        g.dispose();
        return bufferedImage;
        }
    }
}

