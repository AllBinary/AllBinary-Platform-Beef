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

    public class OpenGLImageCache : ImageCache
    {
        public ImageCache imageCache;
        public PreResourceImageUtil preResourceImageUtil;
        public GL10 gl;
        public SynchObject lock;
        public BasicArrayList list;
        public AllBinaryRendererBase3 renderer;

        public void jfields_OpenGLImageCache()
        {
            this.imageCache = ImageCacheFactory.getInstance();
            this.preResourceImageUtil = PreResourceImageUtil.getInstance();
            this.gl = NullGL10.NULL_GL10;
            this.lock = new SynchObject();
            this.list = new BasicArrayListD();
            this.renderer = new AllBinaryRendererBase3();
        }
    

        public this()
        {
            this.jfields_OpenGLImageCache();
        }
    

        public override void addListener(Object renderer)
        {
        this.renderer = ((AllBinaryRendererBase3)(Object)(renderer));
        }
    

        public virtual void update(GL10 gl)
        {
        this.gl = gl;
        {
            for (int32 index = this.list.size() - 1; index >= 0; index--)
            {
                OpenGLESImage openGLESImage = (((OpenGLESImage)(Object)(this.list.objectArray[index])));
                if (!JR.same(openGLESImage, OpenGLESImage.NULL_OPENGL_IMAGE))
                {
                    openGLESImage.set(gl);
                }
            }
        }
        }
    

        public override Image createImage(String caller, int32 width, int32 height)
        {
            var width = width;
            var height = height;
        int32 textureSize = width;
        if (height > width)
        {
            textureSize = height;
        }
        while ((textureSize % 4) != 0)
        {
            textureSize++;
        }
        width = textureSize;
        height = textureSize;
        Image image2 = this.imageCache.get(caller, width, height);
        Image image = this.preResourceImageUtil.encapsulate(image2);
        {
            if (!JR.same(image, NullImage.NULL_IMAGE))
            {
                this.list.add(image);
            }
        }
        return image;
        }
    

        public override Image createImageFromInputStream(Object key, InputStream inputStream)
        {
        Image cachedImage = this.imageCache.getWithKey(key);
        Image image = this.preResourceImageUtil.encapsulate(cachedImage);
        {
            if (!JR.same(image, NullImage.NULL_IMAGE))
            {
                this.list.add(image);
            }
        }
        return image;
        }
    

        public virtual GL10 getGlP()
        {
        return this.gl;
        }
    

        public override void init(Image image)
        {
        {
            {
                if (this.list.contains(image))
                {
                    { JR.Throw(new JRuntimeException()); return; }
                }
                this.list.add(image);
            }
            this.renderer.add(image);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
        }
        }
    }
}

