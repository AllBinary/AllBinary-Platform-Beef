// Generated Code Do Not Modify
namespace AllBinary
{

    public class FileItemUtil
    {
        public LogUtil logUtil;
        public String DEFAULT_CHARSET;
        public static FileItemUtil instance;

        static this()
        {
            FileItemUtil.instance = new FileItemUtil();
        }

        public this()
        {
            this.jfields_FileItemUtil();
        }

        public void jfields_FileItemUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.DEFAULT_CHARSET = "ISO-8859-1";
        }
    

        public static FileItemUtil getInstance()
        {
        return FileItemUtil.instance;
        }
    

        public virtual String getString(int8[] byteArray)
        {
        return JString.newString(byteArray, this.DEFAULT_CHARSET);
        }
    

        public virtual String getString(FileItemStream fileItem)
        {
        return JString.newString(this.getBytes(fileItem), this.DEFAULT_CHARSET);
        }
    

        public virtual int8[] getBytes(FileItemStream fileItem)
        {
        StreamUtil streamUtil = StreamUtil.getInstance();
        InputStream inputStream = null;
        ByteArrayOutputStream outputStream = null;
        {
            defer
            {
            streamUtil.close(outputStream);
            streamUtil.close(inputStream);
            }
            inputStream = fileItem.openStream();
            outputStream = new ByteArrayOutputStream();
            if (fileItem.isFormField())
            {
                this.logUtil.putF(JR.cat("FileItemStream FieldName: ", JR.str(fileItem.getFieldName())), this, "write()");
            }
            else
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Uploaded File FieldName: ");
                stringBuffer.append_(fileItem.getFieldName());
                stringBuffer.append_(" name = ");
                stringBuffer.append_(fileItem.getName());
                this.logUtil.putF(JR.toString(stringBuffer), this, "write()");
            }
            outputStream = ((ByteArrayOutputStream)(Object)(streamUtil.get(inputStream, outputStream, new int8[16384])));
            return outputStream.toByteArray();
        }
        }
    

        public virtual void write(FileItem fileItem, AbFile file)
        {
        fileItem.write(AbFileNativeUtil.get(file));
        }
    }
}

