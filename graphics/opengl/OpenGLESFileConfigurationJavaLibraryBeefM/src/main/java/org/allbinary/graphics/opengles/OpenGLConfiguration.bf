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

    public class OpenGLConfiguration
    {
        public LogUtil logUtil;
        public String FILE;
        public CommonStrings commonStrings;
        public TsUtil tsUtil;
        public bool opengl;
        public OpenGLFeature type;
        public OpenGLFeature imageColor;
        public OpenGLFeature color;
        public OpenGLFeature versionSelector;
        public static Object instance;

        static this()
        {
            OpenGLConfiguration.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_OpenGLConfiguration()
        {
            this.logUtil = LogUtil.getInstance();
            this.FILE = "OpenGLConfiguration.dat";
            this.commonStrings = CommonStrings.getInstance();
            this.tsUtil = TsUtil.getInstance();
            this.opengl = false;
            this.type = OpenGLFeatureFactory.getInstance().OPENGL_AS_GAME_THREAD;
            this.imageColor = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444;
            this.color = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444;
            this.versionSelector = OpenGLFeatureFactory.getInstance().OPENGL_AUTO_SELECT;
        }
    

        public static OpenGLConfiguration getInstance()
        {
        if (JR.same(OpenGLConfiguration.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            OpenGLConfiguration.instance = new OpenGLConfiguration();
        }
        return ((OpenGLConfiguration)(Object)(OpenGLConfiguration.instance));
        }
    

        public this()
        {
            this.jfields_OpenGLConfiguration();
        {
            if (FileFactory.getInstance().isFile(this.FILE))
            {
                this.read();
            }
            else
            {
                this.write();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        }
    

        public void read()
        {
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        FileStreamFactory fileInputStreamFactory = FileStreamFactory.getInstance();
        InputStream fileInputStream = fileInputStreamFactory.getFileInputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE);
        DataInputStream dataInputStream = new DataInputStream(fileInputStream);
        int32 openGLValue = dataInputStream.readInt();
        if (openGLValue == 0)
        {
            this.setOpenGL(false);
        }
        else if (openGLValue == 1)
        {
            this.setOpenGL(true);
        }
        else
        {
            { JR.Throw(new JException("Invalid OpenGL Setting")); return; }
        }
        String version = dataInputStream.readUTF();
        if (this.tsUtil.compareTo(version, openGLFeatureFactory.OPENGL_AUTO_SELECT.getName()) == 0)
        {
            this.setVersionSelector(openGLFeatureFactory.OPENGL_AUTO_SELECT);
        }
        else if (this.tsUtil.compareTo(version, openGLFeatureFactory.OPENGL_MINIMUM.getName()) == 0)
        {
            this.setVersionSelector(openGLFeatureFactory.OPENGL_MINIMUM);
        }
        else
        {
            { JR.Throw(new JException(JR.cat("OpenGLConfiguration: Error reading version selector: ", JR.str(version)))); return; }
        }
        String type = dataInputStream.readUTF();
        if (this.tsUtil.compareTo(type, openGLFeatureFactory.OPENGL_AS_GAME_THREAD.getName()) == 0)
        {
            this.setType(openGLFeatureFactory.OPENGL_AS_GAME_THREAD);
        }
        else if (this.tsUtil.compareTo(type, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName()) == 0)
        {
            this.setType(openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS);
        }
        else
        {
            { JR.Throw(new JException("OpenGLConfiguration: Error reading image color")); return; }
        }
        String imageColor = dataInputStream.readUTF();
        if (this.tsUtil.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0)
        {
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
        }
        else if (this.tsUtil.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0)
        {
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
        }
        else if (this.tsUtil.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0)
        {
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
        }
        else
        {
            { JR.Throw(new JException(JR.cat("OpenGLConfiguration: Error reading image color: ", JR.str(imageColor)))); return; }
        }
        String color = dataInputStream.readUTF();
        if (this.tsUtil.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444.getName()) == 0)
        {
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444);
        }
        else if (this.tsUtil.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565.getName()) == 0)
        {
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565);
        }
        else if (this.tsUtil.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888.getName()) == 0)
        {
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888);
        }
        else
        {
            { JR.Throw(new JException(JR.cat("OpenGLConfiguration: Error reading color: ", JR.str(color)))); return; }
        }
        PreLogUtil.put(JR.cat("Read Configuration: ", JR.str(JR.toString(this))), this, "read");
        }
    

        public virtual void write()
        {
        Closeable closeable = NullCloseable.NULL_CLOSEABLE;
        {
            defer
            {
            StreamUtil.getInstance().close(closeable);
            }
            PreLogUtil.put(JR.cat("Write Configuration: ", JR.str(JR.toString(this))), this, "write");
            FileStreamFactory fileInputStreamFactory = FileStreamFactory.getInstance();
            OutputStream fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE);
            AbDataOutputStream dataOutputStream = new AbDataOutputStream(fileOutputStream);
            closeable = dataOutputStream;
            if (this.isOpenGL())
            {
                dataOutputStream.writeInt(1);
            }
            else
            {
                dataOutputStream.writeInt(0);
            }
            dataOutputStream.writeUTF(this.getVersionSelector().getName());
            dataOutputStream.writeUTF(this.getType().getName());
            dataOutputStream.writeUTF(this.getImageColor().getName());
            dataOutputStream.writeUTF(this.getColor().getName());
            dataOutputStream.flush();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    

        public virtual void init()
        {
        Features features = Features.getInstance();
        if (ChangedGameFeatureListener.getInstance().isChangedFeature(MainFeatureFactory.getInstance().STATIC))
        {
            OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
            if (this.isOpenGL())
            {
                if ((features.isFeature(openGLFeatureFactory.OPENGL_2D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) || features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D))
                {
                    if (!(features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)))
                    {
                        this.logUtil.putF("Turning on OpenGL as Default", this, this.commonStrings.INIT);
                        features.addDefault(OpenGLFeatureFactory.getInstance().OPENGL);
                        this.logUtil.putF(JR.cat("Using OpenGL Type Feature: ", JR.str(this.getType())), this, this.commonStrings.INIT);
                        features.addDefault(this.getType());
                        this.logUtil.putF(JR.cat("Using OpenGL ImageColor Feature: ", JR.str(this.getImageColor())), this, this.commonStrings.INIT);
                        features.addDefault(this.getImageColor());
                        this.logUtil.putF(JR.cat("Using OpenGL Color Feature: ", JR.str(this.getColor())), this, this.commonStrings.INIT);
                        features.addDefault(this.getColor());
                        this.logUtil.putF(JR.cat("Using OpenGL Version Selector Feature: ", JR.str(this.getVersionSelector())), this, this.commonStrings.INIT);
                        features.addDefault(this.getVersionSelector());
                    }
                }
                else
                {
                    this.logUtil.putF("OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", this, this.commonStrings.INIT);
                }
            }
            else
            {
                this.logUtil.putF("OpenGL is Off", this, this.commonStrings.INIT);
            }
        }
        else
        {
            if (this.isOpenGL() && (!(features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL))))
            {
                PreLogUtil.put("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", this, this.commonStrings.INIT);
            }
        }
        PreLogUtil.put(JR.toString(this), this, this.commonStrings.INIT);
        }
    

        public virtual void update(Feature gameFeature, bool colorLocked)
        {
        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        bool modified = false;
        if (JR.same(gameFeature, openGLFeatureFactory.OPENGL))
        {
            if (features.isFeature(gameFeature))
            {
                if (!(this.isOpenGL()))
                {
                    this.setOpenGL(true);
                    modified = true;
                }
            }
            else
            {
                if (this.isOpenGL())
                {
                    this.setOpenGL(false);
                    modified = true;
                }
            }
        }
        if ((JR.same(gameFeature, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) || (JR.same(gameFeature, openGLFeatureFactory.OPENGL_AS_GAME_THREAD)))
        {
            if (features.isFeature(gameFeature))
            {
                if (!JR.same(gameFeature, this.getType()))
                {
                    this.setType(((OpenGLFeature)(Object)(gameFeature)));
                    modified = true;
                }
            }
        }
        if (((JR.same(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)) || (JR.same(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_565))) || (JR.same(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)))
        {
            if (features.isFeature(gameFeature))
            {
                if (!JR.same(this.getImageColor(), gameFeature))
                {
                    this.setImageColor(((OpenGLFeature)(Object)(gameFeature)));
                    if (colorLocked)
                    {
                        if (JR.same(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444))
                        {
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444);
                        }
                        else if (JR.same(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_565))
                        {
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565);
                        }
                        else if (JR.same(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888))
                        {
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888);
                        }
                    }
                    modified = true;
                }
            }
        }
        if (((JR.same(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)) || (JR.same(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565))) || (JR.same(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)))
        {
            if (features.isFeature(gameFeature))
            {
                if (!JR.same(this.getColor(), gameFeature))
                {
                    this.setColor(((OpenGLFeature)(Object)(gameFeature)));
                    modified = true;
                }
            }
        }
        if ((JR.same(gameFeature, openGLFeatureFactory.OPENGL_AUTO_SELECT)) || (JR.same(gameFeature, openGLFeatureFactory.OPENGL_MINIMUM)))
        {
            if (features.isFeature(gameFeature))
            {
                this.setVersionSelector(((OpenGLFeature)(Object)(gameFeature)));
            }
            modified = true;
        }
        if (modified)
        {
            this.write();
        }
        }
    

        public virtual void setOpenGL(bool opengl)
        {
        this.opengl = opengl;
        }
    

        public virtual bool isOpenGL()
        {
        return this.opengl;
        }
    

        public virtual void setImageColor(OpenGLFeature imageColor)
        {
        this.imageColor = imageColor;
        }
    

        public virtual OpenGLFeature getImageColor()
        {
        return this.imageColor;
        }
    

        public virtual void setColor(OpenGLFeature color)
        {
        this.color = color;
        }
    

        public virtual OpenGLFeature getColor()
        {
        return this.color;
        }
    

        public virtual void setVersionSelector(OpenGLFeature versionSelector)
        {
        this.versionSelector = versionSelector;
        }
    

        public virtual OpenGLFeature getVersionSelector()
        {
        return this.versionSelector;
        }
    

        public virtual void setType(OpenGLFeature type)
        {
        this.type = type;
        }
    

        public virtual OpenGLFeature getType()
        {
        return this.type;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        StringUtil stringUtil = StringUtil.getInstance();
        stringBuffer.append_(" isOpenGL: ");
        stringBuffer.appendboolean(this.isOpenGL());
        stringBuffer.append_(" VersionSelector: ");
        stringBuffer.append_(stringUtil.toString(this.getVersionSelector()));
        stringBuffer.append_(" Type: ");
        stringBuffer.append_(stringUtil.toString(this.getType()));
        stringBuffer.append_(" Image Color: ");
        stringBuffer.append_(stringUtil.toString(this.getImageColor()));
        stringBuffer.append_(" Color: ");
        stringBuffer.append_(stringUtil.toString(this.getColor()));
        return JR.toString(stringBuffer);
        }
    }
}

