// Generated Code Do Not Modify
// 
// To change this license header, choose License Headers in Project Properties. 
// To change this template file, choose Tools | Templates 
// and open the template in the editor.  
namespace AllBinary
{

    public class ImagePersistanceUtil
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public static ImagePersistanceUtil instance;

        static this()
        {
            ImagePersistanceUtil.instance = new ImagePersistanceUtil();
        }

        public this()
        {
            this.jfields_ImagePersistanceUtil();
        }

        public void jfields_ImagePersistanceUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public static ImagePersistanceUtil getInstance()
        {
        return ImagePersistanceUtil.instance;
        }
    

        public virtual void saveWithBatik(AbFile file, BufferedImage bufferedImage)
        {
        PNGImageWriter batikPNGImageWriter = new PNGImageWriter();
        AbFileOutputStream fileOutputStream = AbFileOutputStream.createFromAbFile(file);
        {
            defer
            {
            fileOutputStream.flush();
            StreamUtil.getInstance().close(fileOutputStream);
            }
            batikPNGImageWriter.writeImage(bufferedImage, fileOutputStream);
        }
        this.logUtil.putF(JR.cat("Wrote Image: ", JR.str(file.getAbsolutePath())), this, this.commonStrings.SAVE);
        }
    

        public virtual void saveWithImageIO(String filePath, BufferedImage bufferedImage)
        {
        this.saveWithImageIO(new File(filePath), bufferedImage);
        }
    

        public virtual void saveWithImageIO(File file, BufferedImage bufferedImage)
        {
        ImageWriter writer = null;
        ImageOutputStream ios = null;
        {
            defer
            {
            {
                if (ios != null)
                {
                    ios.flush();
                    {
                        if (ios != null)
                        {
                            this.logUtil.putF(JR.toString(ios), ios, this.commonStrings.CLOSE);
                            ios.close();
                        }
                    }
                    if (JR.jcatching)
                    {
                        JException e = (JException)(JR.jcaught);
                        this.logUtil.put(this.commonStrings.EXCEPTION, ios, this.commonStrings.CLOSE, e);
                    }
                }
                if (writer != null)
                {
                    writer.dispose();
                }
            }
            if (JR.jcatching)
            {
                JIOException e2 = (JIOException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e2);
            }
            }
            Iterator iter = ImageIO.getImageWritersByFormatName("jpeg");
            if (!(iter.hasNext()))
            {
                this.logUtil.putF("Unable to save image to jpeg file type.", this, this.commonStrings.SAVE);
                return;
            }
            writer = ((ImageWriter)(Object)(iter.next()));
            ios = ImageIO.createImageOutputStream(file);
            writer.setOutput(ios);
            ImageWriteParam iwp = writer.getDefaultWriteParam();
            iwp.setCompressionMode(ImageWriteParam.MODE_EXPLICIT);
            iwp.setCompressionQuality(0.95f);
            writer.write(null, new IIOImage(bufferedImage, null, null), iwp);
            this.logUtil.putF(JR.cat("Wrote Image: ", JR.str(file.getAbsolutePath())), this, this.commonStrings.SAVE);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
        }
        }
    }
}

