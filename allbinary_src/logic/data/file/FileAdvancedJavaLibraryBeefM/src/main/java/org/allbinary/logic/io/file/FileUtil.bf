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

    public class FileUtil
    {
        public LogUtil logUtil;
        public Directory directory;
        public LogConfigTypeFactory logConfigTypeFactory;
        public CommonStrings commonStrings;
        public StreamUtil streamUtil;
        public String WRITE_LABEL;
        public String DATA_LABEL;
        public String WRITE_METHOD;
        public static FileUtil instance;

        static this()
        {
            FileUtil.instance = new FileUtil();
        }

        public void jfields_FileUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.directory = Directory.getInstance();
            this.logConfigTypeFactory = LogConfigTypeFactory.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.streamUtil = StreamUtil.getInstance();
            this.WRITE_LABEL = "Write file: ";
            this.DATA_LABEL = " data: ";
            this.WRITE_METHOD = "write";
        }
    

        public static FileUtil getInstance()
        {
        return FileUtil.instance;
        }
    

        public this()
        {
            this.jfields_FileUtil();
        }
    

        public virtual void write(InputStream inputStream, AbFile file)
        {
        AbDataOutputStream dataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(file);
        this.write(inputStream, dataOutputStream);
        }
    

        public virtual void write(InputStream inputStream, AbDataOutputStream dataOutputStream)
        {
            var dataOutputStream = dataOutputStream;
        {
            defer
            {
            StreamUtil.getInstance().close(dataOutputStream);
            }
            dataOutputStream = ((AbDataOutputStream)(Object)(StreamUtil.getInstance().get(inputStream, dataOutputStream, new int8[16384])));
            dataOutputStream.flush();
        }
        }
    

        public virtual void write(InputStream inputStream, AbDataOutputStream dataOutputStream, int8[] buffer)
        {
            var dataOutputStream = dataOutputStream;
        {
            defer
            {
            StreamUtil.getInstance().close(dataOutputStream);
            }
            dataOutputStream = ((AbDataOutputStream)(Object)(StreamUtil.getInstance().get(inputStream, dataOutputStream, buffer)));
            dataOutputStream.flush();
        }
        }
    

        public void copy(AbFileInputStream dataInputStream, AbDataOutputStream dataOutputStream)
        {
            var dataOutputStream = dataOutputStream;
        {
            defer
            {
            StreamUtil.getInstance().close(dataOutputStream);
            StreamUtil.getInstance().close(dataInputStream);
            }
            dataOutputStream = ((AbDataOutputStream)(Object)(StreamUtil.getInstance().get(dataInputStream, dataOutputStream, new int8[16384])));
            dataOutputStream.flush();
        }
        }
    

        public AbPath fixPath(AbFile file, AbPath path, AbPath realPath, String cloud)
        {
        int32 beginIndex = JString.indexOf(file.getPath(), cloud) + JString.length(cloud);
        int32 endIndex = JString.indexOf(file.getPath(), file.getName());
        String fixedPathString = JR.cat(JR.str(realPath.toFileSystemString()), JR.str(JString.substring(file.getPath(), beginIndex, endIndex)));
        AbPath fixedPath = new AbPath(fixedPathString, StringUtil.getInstance().EMPTY_STRING);
        this.directory.create(fixedPath);
        String string_ = fixedPath.toFileSystemString();
        if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
        {
            this.logUtil.putF(string_, this, "fixPath");
        }
        AbPath outPath = new AbPath(string_, file.getName());
        return outPath;
        }
    

        public virtual void copyToCloud(AbFile file, AbPath path, AbPath realPath, String cloud)
        {
        this.copyToCloud(file, path, realPath, cloud, false, false);
        }
    

        public virtual void copyToCloud(AbFile file, AbPath path, AbPath realPath, String cloud, bool overwriteNewer, bool overwriteAll)
        {
        {
            AbPath outPath = this.fixPath(file, path, realPath, cloud);
            AbFile outFile = AbFile.createAbFileFromAbPath(outPath);
            if (!(this.copyPrepare(file, outFile, overwriteNewer, overwriteAll)))
            {
                return;
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_("Out File: ");
                    stringBuffer.append_(outFile.getPath());
                    stringBuffer.append_(" In File: ");
                    stringBuffer.append_(file.getPath());
                    stringBuffer.append_(" to cloud.");
                    this.logUtil.putF(JR.toString(stringBuffer), FileUtil.getInstance(), "copyToCloud");
                }
            }
            AbDataOutputStream dataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(outFile);
            AbFileInputStream fileInputStream = new AbFileLocalInputStream(file);
            this.copy(fileInputStream, dataOutputStream);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILEERROR))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Error Copying File File: ");
                stringBuffer.append_(JR.toString(file));
                stringBuffer.append_(" to cloud.");
                this.logUtil.put(JR.toString(stringBuffer), FileUtil.getInstance(), "copyToCloud", e);
            }
            { JR.Throw(e); return; }
        }
        }
    

        public virtual void copyToCloud(AbFile file, AbFile outFile)
        {
        this.copyToCloud(file, outFile, false, false);
        }
    

        public virtual void copyToCloud(AbFile file, AbFile outFile, bool overwriteNewer, bool overwriteAll)
        {
        {
            StringMaker stringBuffer = new StringMaker();
            if (!(this.copyPrepare(file, outFile, overwriteNewer, overwriteAll)))
            {
                return;
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
                {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append_("Out File: ");
                    stringBuffer.append_(outFile.getPath());
                    stringBuffer.append_(" In File: ");
                    stringBuffer.append_(file.getPath());
                    stringBuffer.append_(" to cloud.");
                    this.logUtil.putF(JR.toString(stringBuffer), FileUtil.getInstance(), "copyToCloud");
                }
            }
            AbDataOutputStream dataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(outFile);
            AbFileInputStream fileInputStream = new AbFileLocalInputStream(file);
            this.copy(fileInputStream, dataOutputStream);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILEERROR))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Error Copying File File: ");
                stringBuffer.append_(JR.toString(file));
                stringBuffer.append_(" to cloud.");
                this.logUtil.put(JR.toString(stringBuffer), FileUtil.getInstance(), "copyToCloud", e);
            }
            { JR.Throw(e); return; }
        }
        }
    

        public bool copyPrepare(AbFile fromFile, AbFile toFile, bool overwriteNewer, bool overwriteAll)
        {
        if (toFile.exists())
        {
            StringMaker stringBuffer = new StringMaker();
            if (overwriteAll)
            {
                if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
                {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append_("Overwriting File: ");
                    stringBuffer.append_(toFile.getPath());
                    this.logUtil.putF(JR.toString(stringBuffer), FileUtil.getInstance(), "copyFile");
                }
                toFile.delete_();
                toFile.createNewFile();
            }
            else if ((toFile.lastModified() < fromFile.lastModified()) && overwriteNewer)
            {
                if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
                {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append_("Newer by: ");
                    stringBuffer.appendlong(fromFile.lastModified() - toFile.lastModified());
                    stringBuffer.append_("ms ");
                    stringBuffer.append_("Copying File: ");
                    stringBuffer.append_(toFile.getPath());
                    this.logUtil.putF(JR.toString(stringBuffer), FileUtil.getInstance(), "copyFile");
                }
                toFile.delete_();
                toFile.createNewFile();
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
                {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append_("File Already Exists");
                    if (overwriteNewer)
                    {
                        stringBuffer.append_(" And Is Not Older");
                    }
                    else
                    {
                        stringBuffer.append_(" And Not A In Overwrite Mode");
                    }
                    stringBuffer.append_(CommonLabels.getInstance().COLON_SEP);
                    stringBuffer.append_(toFile.getPath());
                    this.logUtil.putF(JR.toString(stringBuffer), FileUtil.getInstance(), "copyFile");
                }
                return false;
            }
        }
        else
        {
            toFile.createNewFile();
        }
        return true;
        }
    

        public void copyFile(AbFile fromFile, AbFile toFile)
        {
        this.copyFile(fromFile, toFile, false, false);
        }
    

        public void copyFile(AbFile fromFile, AbFile toFile, bool overwriteNewer, bool overwriteAll)
        {
        {
            if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Copying ");
                stringBuffer.appendlong(fromFile.length());
                stringBuffer.append_(" bytes from File: ");
                stringBuffer.append_(fromFile.getPath());
                stringBuffer.append_(" to: ");
                stringBuffer.append_(toFile.getPath());
                this.logUtil.putF(JR.toString(stringBuffer), FileUtil.getInstance(), "copyFile");
            }
            if (!(this.copyPrepare(fromFile, toFile, overwriteNewer, overwriteAll)))
            {
                return;
            }
            AbDataOutputStream dataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(toFile);
            AbFileInputStream fileInputStream = AbFileInputStream.createFromAbFile(fromFile);
            this.copy(fileInputStream, dataOutputStream);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILEERROR))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Error Copying File fromFile: ");
                stringBuffer.append_(JR.toString(fromFile));
                stringBuffer.append_(" to: ");
                stringBuffer.append_(JR.toString(toFile));
                this.logUtil.put(JR.toString(stringBuffer), FileUtil.getInstance(), "copyFile", e);
            }
            { JR.Throw(e); return; }
        }
        }
    

        public static String getNewDirectory(AbFile fromFile)
        {
        String newDirectory = fromFile.getPath();
        String separatorChar = FilePathData.getInstance().PATH_START;
        if (AbIOSystem.getInstance().isType("com.vobject.appengine.java.io"))
        {
            separatorChar = AbPathData.getInstance().SEPARATOR;
        }
        int32 lastIndex = JString.lastIndexOf(newDirectory, separatorChar);
        if (lastIndex >= JString.length(newDirectory))
        {
            newDirectory = JString.substring(newDirectory, 0, JString.length(newDirectory) - 1);
            lastIndex = JString.lastIndexOf(newDirectory, separatorChar);
        }
        return JString.substring(newDirectory, lastIndex, JString.length(newDirectory));
        }
    

        public virtual void copyDirectoryPortion(AbPath fromDirectoryAbPath, AbPath toDirectoryAbPath, bool overwriteNewer, bool overwriteAll, int32 current, int32 total)
        {
        AbFile file = AbFile.createAbFileFromAbPath(fromDirectoryAbPath);
        if (!(file.isDirectory()))
        {
            { JR.Throw(new JException(JR.cat("Not a directory: ", JR.str(file.getPath())))); return; }
        }
        BasicArrayList fileList = this.directory.search(file, true);
        int32 size = fileList.size();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Searched: ");
        stringBuffer.append_(file.getPath());
        stringBuffer.append_(" Total: ");
        stringBuffer.appendint(size);
        int32 portion = (size / total) + 1;
        int32 start = portion * current;
        int32 end = start + portion;
        if (end > size)
        {
            end = size;
        }
        stringBuffer.append_(" Section: ");
        stringBuffer.appendint(start);
        stringBuffer.append_(" - ");
        stringBuffer.appendint(end);
        if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
        {
            this.logUtil.putF(JR.toString(stringBuffer), FileUtil.getInstance(), "copySomeFilesToDirectory()");
        }
        AbFile nextFile = null;
        for (int32 index = start; index < end; index++)
        {
            nextFile = ((AbFile)(Object)(fileList.get(index)));
            if (nextFile.isDirectory())
            {
            }
            else
            {
                String path = new AbPath(nextFile.getPath(), StringUtil.getInstance().EMPTY_STRING).getPath();
                int32 beginIndex = JString.length(fromDirectoryAbPath.getPath());
                if (JString.indexOf(path, URLGLOBALS.getWebappPath()) < 0)
                {
                    beginIndex -= JString.length(new AbPath(URLGLOBALS.getWebappPath(), StringUtil.getInstance().EMPTY_STRING).getPath());
                }
                String newPath = JR.cat(JR.str(toDirectoryAbPath.toFileSystemString()), JR.str(JString.substring(path, beginIndex)));
                AbFile toFile = AbFile.createAbFileFromAbPath(new AbPath(newPath, StringUtil.getInstance().EMPTY_STRING));
                this.copyFile(nextFile, toFile, overwriteNewer, overwriteAll);
            }
        }
        }
    

        public void copyDirectory(AbFile fromFile, AbFile to)
        {
        {
            if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Copying Directory from: ");
                stringBuffer.append_(fromFile.getPath());
                stringBuffer.append_(" to: ");
                stringBuffer.append_(to.getPath());
                this.logUtil.putF(JR.toString(stringBuffer), FileUtil.getInstance(), "copyDirectory");
            }
            String newDirectory = FileUtil.getNewDirectory(fromFile);
            AbPath newDirectoryAbPath = new AbPath(JR.cat(JR.cat(JR.str(to.getPath()), JR.str(AbPathData.getInstance().SEPARATOR)), JR.str(newDirectory)), StringUtil.getInstance().EMPTY_STRING);
            if (!(this.directory.create(newDirectoryAbPath)))
            {
                { JR.Throw(new JException(JR.cat("Failed to create directory: ", JR.str(newDirectoryAbPath)))); return; }
            }
            AbFile[] fileArray = FileWrapperUtil.wrapFiles(fromFile.listFiles());
            int32 size = ((int32)fileArray.Count);
            if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Copying ");
                stringBuffer.appendint(size);
                stringBuffer.append_(" files from: ");
                stringBuffer.append_(fromFile.getPath());
                stringBuffer.append_(" to: ");
                stringBuffer.append_(to.getPath());
                this.logUtil.putF(JR.toString(stringBuffer), FileUtil.getInstance(), "copyDirectory");
            }
            AbFile file = null;
            for (int32 index = 0; index < size; index++)
            {
                file = fileArray[index];
                if (file.isFile())
                {
                    this.copyFile(file, AbFile.createAbFilePathAndName(JR.toString(newDirectoryAbPath), file.getName()));
                }
                else if (file.isDirectory())
                {
                    this.copyDirectory(file, AbFile.createAbFileFromAbPath(newDirectoryAbPath));
                }
                else
                {
                    { JR.Throw(new JException("File Copy Error")); return; }
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILEERROR))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Error Copying Directory fromFile: ");
                stringBuffer.append_(JR.toString(fromFile));
                stringBuffer.append_(" to: ");
                stringBuffer.append_(JR.toString(to));
                this.logUtil.put(JR.toString(stringBuffer), FileUtil.getInstance(), "copyDirectory", e);
            }
            { JR.Throw(e); return; }
        }
        }
    

        public virtual bool copy(AbPath fromAbPath, AbPath to)
        {
        String COPY = "copy";
        {
            if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Copying AbPaths from: ");
                stringBuffer.append_(JR.toString(fromAbPath));
                stringBuffer.append_(" to: ");
                stringBuffer.append_(JR.toString(to));
                this.logUtil.putF(JR.toString(stringBuffer), FileUtil.getInstance(), COPY);
            }
            if (fromAbPath == null)
            {
                { JR.Throw(new JException("Cannot Copy From A Null Location")); return default; }
            }
            if (to == null)
            {
                { JR.Throw(new JException("Cannot Copy To A Null Location")); return default; }
            }
            AbFile fromLocationFile = AbFile.createAbFileFromAbPath(fromAbPath);
            AbFile toLocationFile = AbFile.createAbFileFromAbPath(to);
            if (fromLocationFile.isFile())
            {
                if (toLocationFile.isDirectory())
                {
                    AbFile file = AbFile.createAbFileWithChild(toLocationFile, fromLocationFile.getName());
                    this.copyFile(fromLocationFile, file);
                    if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
                    {
                        StringMaker stringBuffer = new StringMaker();
                        stringBuffer.append_("Copied file=");
                        stringBuffer.append_(fromLocationFile.getName());
                        stringBuffer.append_(" from: ");
                        stringBuffer.append_(fromLocationFile.getPath());
                        stringBuffer.append_(" to: ");
                        stringBuffer.append_(toLocationFile.getPath());
                        this.logUtil.putF(JR.toString(stringBuffer), FileUtil.getInstance(), COPY);
                    }
                }
                else
                {
                    this.copyFile(fromLocationFile, toLocationFile);
                    if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
                    {
                        StringMaker stringBuffer = new StringMaker();
                        stringBuffer.append_("Copied file with new name ");
                        stringBuffer.append_(" from: ");
                        stringBuffer.append_(fromLocationFile.getPath());
                        stringBuffer.append_(" to: ");
                        stringBuffer.append_(toLocationFile.getPath());
                        this.logUtil.putF(JR.toString(stringBuffer), FileUtil.getInstance(), COPY);
                    }
                }
            }
            else if (fromLocationFile.isDirectory() && toLocationFile.isDirectory())
            {
                if (JString.charAt(fromAbPath.toFileSystemString(), JString.length(fromAbPath.toFileSystemString()) - 1) == File.separatorChar)
                {
                    if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
                    {
                        this.logUtil.putF("Copying subdirectories", FileUtil.getInstance(), COPY);
                    }
                    AbFile[] fileArray = FileWrapperUtil.wrapFiles(fromLocationFile.listFiles());
                    for (int32 index = 0; index < ((int32)fileArray.Count); index++)
                    {
                        AbFile file = fileArray[index];
                        if (file.isFile())
                        {
                            AbFile aFile = AbFile.createAbFileWithChild(toLocationFile, file.getName());
                            this.copyFile(file, aFile);
                        }
                        else if (file.isDirectory())
                        {
                            this.copyDirectory(file, toLocationFile);
                        }
                        else
                        {
                            { JR.Throw(new JException("File Copy Error")); return default; }
                        }
                    }
                    if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
                    {
                        this.logUtil.putF("Copied subdirectories", FileUtil.getInstance(), COPY);
                    }
                }
                else
                {
                    if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
                    {
                        this.logUtil.putF("Copyinhg directory", FileUtil.getInstance(), COPY);
                    }
                    this.copyDirectory(fromLocationFile, toLocationFile);
                    if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILE))
                    {
                        this.logUtil.putF("Copied directory", FileUtil.getInstance(), COPY);
                    }
                }
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(this.logConfigTypeFactory.FILEERROR))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Error Copying fromAbPath: ");
                stringBuffer.append_(JR.toString(fromAbPath));
                stringBuffer.append_(" to: ");
                stringBuffer.append_(JR.toString(to));
                this.logUtil.put(JR.toString(stringBuffer), FileUtil.getInstance(), COPY, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual bool shouldSkip(AbFile file, String[] skipFiles)
        {
        int32 size = ((int32)skipFiles.Count);
        String skipFile = null;
        for (int32 index = 0; index < size; index++)
        {
            skipFile = skipFiles[index];
            if (JString.compareTo(file.getPath(), skipFile) == 0)
            {
                return true;
            }
        }
        return false;
        }
    

        public virtual void write(String filePath, String string_)
        {
        AbDataOutputStream dataOutputStream = null;
        {
            defer
            {
            StreamUtil.getInstance().close(dataOutputStream);
            }
            PreLogUtil.put(JR.toString(new StringMaker().append_(this.WRITE_LABEL).append_(filePath).append_(this.DATA_LABEL).append_(string_)), this, this.WRITE_METHOD);
            FileStreamFactory fileInputStreamFactory = FileStreamFactory.getInstance();
            OutputStream fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, filePath);
            dataOutputStream = new AbDataOutputStream(fileOutputStream);
            dataOutputStream.write(JString.getBytes(string_), 0, JString.length(string_));
            dataOutputStream.flush();
        }
        }
    

        public virtual BasicArrayList loadFileAsList(AbFile file, int32 max, int8[] byteArray1)
        {
        return FileUtil2.getInstance().loadFileAsList(file, max, byteArray1);
        }
    }
}

