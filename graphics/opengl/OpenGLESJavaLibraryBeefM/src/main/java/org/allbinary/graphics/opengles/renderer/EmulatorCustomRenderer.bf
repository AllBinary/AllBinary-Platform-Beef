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

    public class EmulatorCustomRenderer
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public RendererStrings renderStrings;

        public this()
        {
            this.jfields_EmulatorCustomRenderer();
        }

        public void jfields_EmulatorCustomRenderer()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.renderStrings = RendererStrings.getInstance();
        }
    

        public virtual void onSurfaceCreated(GL10 gl, EGLConfig eglConfig)
        {
        this.logUtil.putF(this.commonStrings.START, this, this.renderStrings.ON_SURFACE_CREATED);
        InitEmulatorFactory initEmulatorFactory = InitEmulatorFactory.getInstance();
        if (!(initEmulatorFactory.isInitEmulator()))
        {
            {
                String WAIT_FOR_EMULATOR = "Waiting on Emulator Initialization";
                while (!(initEmulatorFactory.isInitEmulator()))
                {
                    PreLogUtil.put(WAIT_FOR_EMULATOR, this, this.renderStrings.ON_SURFACE_CREATED);
                    Thread.sleep(180);
                }
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e);
            }
        }
        }
    }
}

