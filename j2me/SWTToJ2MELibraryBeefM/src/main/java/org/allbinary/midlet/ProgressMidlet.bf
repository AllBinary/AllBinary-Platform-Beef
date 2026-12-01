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

    public class ProgressMidlet : AllBinaryMidlet
    {
        public LogUtil logUtil;
        public AbeClientInformationInterface abeClientInformation;

        public void jfields_ProgressMidlet()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(ClientInformationFactory clientInformationFactory)
        {
            this.jfields_ProgressMidlet();
        this.preInit();
        this.abeClientInformation = clientInformationFactory.getInstance();
        }
    

        public virtual void preInit()
        {
        }
    

        public virtual void exitProgress(bool isProgress)
        {
        Processor processor = MidletExitProcessorFactory.getInstance().getExitInstance(this);
        {
            ThreadPool primaryThreadPool = PrimaryThreadPool.getInstance();
            Runnable runnable = new ExitRunnable(this, processor, isProgress);
            primaryThreadPool.runTask(runnable);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "exit", e);
            {
                processor.process();
            }
            if (JR.jcatching)
            {
                JException e2 = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "exit", e);
            }
        }
        }
    }
}

