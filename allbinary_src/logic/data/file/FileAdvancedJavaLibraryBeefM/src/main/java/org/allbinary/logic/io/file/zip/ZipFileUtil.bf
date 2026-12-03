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

    public class ZipFileUtil
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public static ZipFileUtil instance;

        static this()
        {
            ZipFileUtil.instance = new ZipFileUtil();
        }

        public this()
        {
            this.jfields_ZipFileUtil();
        }

        public void jfields_ZipFileUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public static ZipFileUtil getInstance()
        {
        return ZipFileUtil.instance;
        }
    

        public virtual void create(String outFilename, BasicArrayList fileBasicArrayList)
        {
        {
            AbFile zipFile = AbFile.createAbFile(outFilename);
            if (zipFile.exists())
            {
                zipFile.delete_();
            }
            zipFile.createNewFile();
            ZipOutputStream outputStream = new ZipOutputStream(AbFileOutputStream.createFromAbFile(zipFile));
            StreamUtil streamUtil = StreamUtil.getInstance();
            StringMaker stringBuffer = new StringMaker();
            int8[] byteArray = new int8[16384];
            AbFileInputStream fileInputStream = null;
            int32 size = fileBasicArrayList.size();
            int32 current = 0;
            for (int32 i = 0; i < size; i++)
            {
                AbFile file = ((AbFile)(Object)(fileBasicArrayList.get(i)));
                if (file.isDirectory())
                {
                }
                else if (file.isFile())
                {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.appendint(current);
                    stringBuffer.append_(" Creating Zip File Entry: ");
                    stringBuffer.append_(file.getPath());
                    this.logUtil.putF(JR.toString(stringBuffer), this, "create()");
                    {
                        fileInputStream = AbFileInputStream.createFromAbFile(file);
                        outputStream.putNextEntry(new ZipEntry(file.getPath()));
                        streamUtil.get(fileInputStream, outputStream, byteArray);
                        outputStream.closeEntry();
                        streamUtil.close(fileInputStream);
                    }
                    if (JR.jcatching)
                    {
                        JException e = (JException)(JR.jcaught);
                        this.logUtil.putF(JR.cat("Skipping File (Probably Local): ", JR.str(file.getPath())), this, "create()");
                    }
                }
                current++;
            }
            streamUtil.close(outputStream);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "create", e);
        }
        }
    

        public virtual void unzip(String path, AbFile zipFile, String fileName)
        {
        int8[] buffer = new int8[16384];
        ZipInputStream inputStream = null;
        {
            defer
            {
            StreamUtil.getInstance().close(inputStream);
            }
            inputStream = new ZipInputStream(AbFileInputStream.createFromAbFile(zipFile));
            ZipEntry zipEntry = null;
            StringMaker stringBuffer = new StringMaker();
            FileUtil fileUtil = FileUtil.getInstance();
            while (((zipEntry = inputStream.getNextEntry())) != null)
            {
                String entryName = zipEntry.getName();
                if (zipEntry.isDirectory())
                {
                }
                else
                {
                    AbFile entryFile = AbFile.createAbFile(JR.cat(JR.str(path), JR.str(entryName)));
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append_("ZipEntry Name: ");
                    stringBuffer.append_(entryName);
                    stringBuffer.append_(" isFile: ");
                    stringBuffer.appendboolean(entryFile.isFile());
                    stringBuffer.append_(" isDirectory: ");
                    stringBuffer.appendboolean(entryFile.isDirectory());
                    stringBuffer.append_(" getParent: ");
                    stringBuffer.append_(entryFile.getParent());
                    this.logUtil.putF(JR.toString(stringBuffer), this, "unzip");
                    AbDataOutputStream dataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(entryFile);
                    fileUtil.write(inputStream, dataOutputStream, buffer);
                }
                inputStream.closeEntry();
            }
        }
        }
    }
}

