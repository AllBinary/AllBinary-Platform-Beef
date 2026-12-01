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

    public class OpenGLCapabilities
    {
        public LogUtil logUtil;
        public bool CUSTOM_GL_SURFACE_VIEW;
        public StringUtil stringUtil;
        public bool initialized;
        public String glVersionString;
        public String glShaderVersionString;
        public int32 shaderVersion;
        public String glRenderer;
        public String glVendor;
        public String glExtensions;
        public bool possiblyAccelerated;
        public String acceleratedString;
        public int32 maxTextureSize;
        public String VERSION_1_0;
        public String VERSION_1_1;
        public String VERSION_2_0;
        public String VERSION_3_0;
        public String VERSION_3_1;
        public String VERSION_3_2;
        public String VERSION_HIGHER_THAN_EXISTS;
        public String VERSION_UNK;
        public String GL_EXT_GPU_SHADER_100;
        public String GL_EXT_GPU_SHADER4;
        public String glVersion;
        public String glInstanceVersion;
        public bool glExtensionDrawTexture;
        public bool glThreedDrawTexture;
        public bool glExtensionGPUShader4;
        public bool glExtensionGPUShader100;
        public bool vertexBufferObjectSupport;
        public static OpenGLCapabilities instance;

        static this()
        {
            OpenGLCapabilities.instance = new OpenGLCapabilities();
        }

        public void jfields_OpenGLCapabilities()
        {
            this.logUtil = LogUtil.getInstance();
            this.CUSTOM_GL_SURFACE_VIEW = true;
            this.stringUtil = StringUtil.getInstance();
            this.initialized = false;
            this.glVersionString = this.stringUtil.EMPTY_STRING;
            this.glShaderVersionString = this.stringUtil.EMPTY_STRING;
            this.shaderVersion = 0;
            this.glRenderer = this.stringUtil.EMPTY_STRING;
            this.glVendor = this.stringUtil.EMPTY_STRING;
            this.glExtensions = this.stringUtil.EMPTY_STRING;
            this.acceleratedString = this.stringUtil.EMPTY_STRING;
            this.maxTextureSize = 64;
            this.VERSION_1_0 = "1.0";
            this.VERSION_1_1 = "1.1";
            this.VERSION_2_0 = "2.0";
            this.VERSION_3_0 = "3.0";
            this.VERSION_3_1 = "3.1";
            this.VERSION_3_2 = "3.2";
            this.VERSION_HIGHER_THAN_EXISTS = "999.999";
            this.VERSION_UNK = "Unk";
            this.GL_EXT_GPU_SHADER_100 = "GL_ARB_shading_language_100";
            this.GL_EXT_GPU_SHADER4 = "GL_EXT_gpu_shader4";
            this.glVersion = this.glVersionString;
            this.glInstanceVersion = this.VERSION_UNK;
        }
    

        public static OpenGLCapabilities getInstance()
        {
        return OpenGLCapabilities.instance;
        }
    

        public this()
        {
            this.jfields_OpenGLCapabilities();
        }
    

        public virtual bool isInitialized()
        {
        return this.initialized;
        }
    

        public void requireInitialization()
        {
        }
    

        public virtual void initCapabilities(GL10 gl)
        {
        String METHOD_NAME = "initGLCapabilities";
        {
            Features features = Features.getInstance();
            OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
            OpenGLImageSpecificFactory openGLImageSpecificFactory = OpenGLImageSpecificFactory.getInstance();
            StringMaker stringBuffer = new StringMaker();
            this.glVersionString = gl.glGetString(GL10.JStatic.GL_VERSION);
            int32 GL_SHADING_LANGUAGE_VERSION = 0x8b8c;
            this.glShaderVersionString = gl.glGetString(GL_SHADING_LANGUAGE_VERSION);
            if (this.glShaderVersionString == null)
            {
                this.glShaderVersionString = this.stringUtil.EMPTY_STRING;
            }
            {
                if ((this.glShaderVersionString != null) && (JString.indexOf(this.glShaderVersionString, ((char16)'.')) >= 0))
                {
                    int32 startIndex = JString.lastIndexOf(this.glShaderVersionString, (int32)(((char16)' ')));
                    if (startIndex >= 0)
                    {
                        this.glShaderVersionString = JString.substring(this.glShaderVersionString, startIndex + 1);
                    }
                    this.shaderVersion = JInteger.parseInt(JString.replace(this.glShaderVersionString, CommonSeps.getInstance().PERIOD, StringUtil.getInstance().EMPTY_STRING));
                }
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, METHOD_NAME, e);
            }
            this.glRenderer = gl.glGetString(GL10.JStatic.GL_RENDERER);
            this.glVendor = gl.glGetString(GL10.JStatic.GL_VENDOR);
            this.glExtensions = gl.glGetString(GL10.JStatic.GL_EXTENSIONS);
            if (JString.indexOf(this.glExtensions, this.GL_EXT_GPU_SHADER_100) >= 0)
            {
                this.glExtensionGPUShader100 = true;
            }
            else
            {
                this.glExtensionGPUShader100 = false;
            }
            if (JString.indexOf(this.glExtensions, this.GL_EXT_GPU_SHADER4) >= 0)
            {
                this.glExtensionGPUShader4 = true;
            }
            else
            {
                this.glExtensionGPUShader4 = false;
            }
            if (this.glRenderer == null)
            {
                this.glRenderer = this.stringUtil.EMPTY_STRING;
            }
            if (JString.indexOf(JString.toLowerCase(this.glRenderer), "pixelflinger") >= 0)
            {
                this.acceleratedString = JR.cat("Probably Not for ", JR.str(this.glRenderer));
                this.possiblyAccelerated = false;
            }
            else
            {
                this.acceleratedString = JR.cat("Probably for ", JR.str(this.glRenderer));
                this.possiblyAccelerated = true;
            }
            this.glExtensionDrawTexture = false;
            if (this.glVersionString == null)
            {
                this.glVersionString = this.stringUtil.EMPTY_STRING;
                this.glVersion = this.VERSION_UNK;
            }
            else if (JString.indexOf(this.glVersionString, " 1.0") >= 0)
            {
                this.glVersion = this.VERSION_1_0;
            }
            else if (JString.indexOf(this.glVersionString, " 1.1") >= 0)
            {
                this.glVersion = this.VERSION_1_1;
            }
            else
            {
                this.glVersion = this.VERSION_UNK;
            }
            if ((gl is GL11))
            {
                this.glInstanceVersion = this.VERSION_1_1;
            }
            else if ((gl is GL10))
            {
                this.glInstanceVersion = this.VERSION_1_0;
            }
            if (this.glVendor == null)
            {
                this.glVendor = this.stringUtil.EMPTY_STRING;
            }
            if (this.glExtensions == null)
            {
                this.glExtensions = this.stringUtil.EMPTY_STRING;
            }
            if (this.possiblyAccelerated)
            {
                PreLogUtil.put(JR.toString(new StringMaker().append_("VBO:?").appendboolean((JR.sameString(this.glInstanceVersion, this.VERSION_1_1))).append_("||").appendboolean(this.isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))), this, METHOD_NAME);
                if (((JR.sameString(this.glInstanceVersion, this.VERSION_1_1)) || this.isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT)))
                {
                    if (AndroidUtil.isAndroid())
                    {
                        PreLogUtil.put("VBO implementation was detected, but disabled by default for Android", this, METHOD_NAME);
                    }
                    else
                    {
                        PreLogUtil.put("VBO implementation was detected, but disabled for now", this, METHOD_NAME);
                    }
                }
            }
            StringUtil stringUtil = StringUtil.getInstance();
            if (features.isDefault(openGLFeatureFactory.OPENGL_AUTO_SELECT))
            {
                if (this.vertexBufferObjectSupport)
                {
                    openGLImageSpecificFactory.setImageFactory(new OpenGLESGL11VBOImageFactory());
                }
                else
                {
                    stringBuffer.append_("OpenGL is on but ");
                    stringBuffer.append_(stringUtil.toString(openGLFeatureFactory.OPENGL_DRAW_TEXTURE));
                    stringBuffer.append_(" was not available");
                    PreLogUtil.put(JR.toString(stringBuffer), this, METHOD_NAME);
                    openGLImageSpecificFactory.setImageFactory(new OpenGLESGL10ImageFactory());
                }
            }
            else
            {
                stringBuffer.append_(stringUtil.toString(openGLFeatureFactory.OPENGL_AUTO_SELECT));
                stringBuffer.append_(" is not on");
                PreLogUtil.put(JR.toString(stringBuffer), this, METHOD_NAME);
                openGLImageSpecificFactory.setImageFactory(new OpenGLESGL10ImageFactory());
            }
            int32[] maxTextureSizeArray = new int32[1];
            gl.glGetIntegerv(GL10.JStatic.GL_MAX_TEXTURE_SIZE, maxTextureSizeArray, 0);
            this.maxTextureSize = maxTextureSizeArray[0];
            this.initialized = true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, METHOD_NAME, e);
        }
        }
    

        public bool isExtension(OpenGLFeature gameFeature)
        {
        int32 index = JString.indexOf(this.glExtensions, gameFeature.getName());
        if (index >= 0)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual bool isGlExtensionDrawTexture()
        {
        this.requireInitialization();
        return this.glExtensionDrawTexture;
        }
    

        public virtual bool isGlExtensionGPUShader100()
        {
        return this.glExtensionGPUShader100;
        }
    

        public virtual bool isGlExtensionGPUShader4()
        {
        this.requireInitialization();
        return this.glExtensionGPUShader4;
        }
    

        public virtual String getGlVersion()
        {
        this.requireInitialization();
        return this.glVersion;
        }
    

        public virtual String getGlVersionString()
        {
        this.requireInitialization();
        return this.glVersionString;
        }
    

        public virtual String getGlShaderVersion()
        {
        this.requireInitialization();
        return this.glShaderVersionString;
        }
    

        public virtual bool isGlThreedDrawTexture()
        {
        this.requireInitialization();
        return this.glThreedDrawTexture;
        }
    

        public virtual String getGlRenderer()
        {
        this.requireInitialization();
        return this.glRenderer;
        }
    

        public virtual bool isVertexBufferObjectSupport()
        {
        this.requireInitialization();
        return this.vertexBufferObjectSupport;
        }
    

        public virtual bool isTextureSizeValid(int32 widthAndHeight)
        {
        this.requireInitialization();
        if (this.maxTextureSize >= widthAndHeight)
        {
            return true;
        }
        return false;
        }
    

        public override String toString()
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("GL_VERSION: ");
        stringBuffer.append_(this.glVersionString);
        stringBuffer.append_(" GL_SHADING_LANGUAGE_VERSION: ");
        stringBuffer.append_(this.glShaderVersionString);
        stringBuffer.append_(" GL_RENDERER: ");
        stringBuffer.append_(this.glRenderer);
        stringBuffer.append_(" GL_VENDOR: ");
        stringBuffer.append_(this.glVendor);
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_(" Is Accelerated: ");
        stringBuffer.append_(this.acceleratedString);
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_(" VBO Support: ");
        stringBuffer.appendboolean(this.isVertexBufferObjectSupport());
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_(" Max Texture Size: ");
        stringBuffer.appendint(this.maxTextureSize);
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_(" GL_EXTENSIONS: ");
        {
            Tokenizer tokenizer = new Tokenizer(commonSeps.SPACE);
            BasicArrayList list = tokenizer.getTokensFromString(this.glExtensions, new BasicArrayListD());
            int32 size = list.size();
            for (int32 index = 0; index < size; index++)
            {
                stringBuffer.append_(commonSeps.NEW_LINE);
                stringBuffer.append_(this.stringUtil.toString(list.objectArray[index]));
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.TOSTRING, e);
        }
        return JR.toString(stringBuffer);
        }
    }
}

