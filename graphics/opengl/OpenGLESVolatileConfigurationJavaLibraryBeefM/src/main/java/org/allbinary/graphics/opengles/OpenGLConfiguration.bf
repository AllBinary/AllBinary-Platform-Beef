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
        public CommonStrings commonStrings;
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
            this.commonStrings = CommonStrings.getInstance();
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
        }
    

        public virtual void write()
        {
        }
    

        public virtual void init()
        {
        Features features = Features.getInstance();
        if (ChangedGameFeatureListener.getInstance().isChangedFeature(MainFeatureFactory.getInstance().STATIC))
        {
            if (this.isOpenGL())
            {
                if (!(features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)))
                {
                    this.logUtil.putF("Turning on OpenGL", this, this.commonStrings.INIT);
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
                this.logUtil.putF("OpenGL is Off", this, this.commonStrings.INIT);
            }
        }
        else
        {
            if (this.isOpenGL() && (!(features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL))))
            {
                PreLogUtil.put("OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)", this, this.commonStrings.INIT);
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

