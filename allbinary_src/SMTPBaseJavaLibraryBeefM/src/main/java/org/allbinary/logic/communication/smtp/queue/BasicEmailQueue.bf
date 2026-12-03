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

    public class BasicEmailQueue : BasicQueue, EmailQueueInterface
    {
        public LogUtil logUtil;
        public static BasicEmailQueue instance;
        public static BasicEmailQueue basicEmailQueue;

        static this()
        {
            BasicEmailQueue.instance = new BasicEmailQueue();
        }

        public void jfields_BasicEmailQueue()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_BasicEmailQueue();
        }
    

        public static BasicEmailQueue getInstance()
        {
        if (BasicEmailQueue.basicEmailQueue == null)
        {
            BasicEmailQueue.basicEmailQueue = new BasicEmailQueue();
        }
        return BasicEmailQueue.basicEmailQueue;
        }
    

        public override bool offer(EmailInterface emailInterface)
        {
        this.offer(((Object)(emailInterface)));
        this.post(emailInterface);
        return true;
        }
    

        public void remove(EmailInterface emailInterface)
        {
        this.remove(((Object)(emailInterface)));
        }
    

        public virtual EmailInterface remove()
        {
        return null;
        }
    

        public void post(EmailInterface emailInterface)
        {
        if (this.send(emailInterface))
        {
            this.remove(emailInterface);
            this.processAllUnsent();
        }
        }
    

        public virtual void processAllUnsent()
        {
        int32 size = this.queueVector.size();
        for (int32 index = 0; index < size; index++)
        {
            EmailInterface emailInterface = ((EmailInterface)(Object)(this.queueVector.get(index)));
            if (this.send(emailInterface))
            {
                this.remove(emailInterface);
                this.processAllUnsent();
            }
        }
        }
    

        public bool send(EmailInterface emailInterface)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
            {
                this.logUtil.putF(JR.cat("Sending: ", JR.str(emailInterface.log())), this, "send");
            }
            Transport.send(emailInterface.getMimeMessage());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
            {
                this.logUtil.putF(JR.cat("Email Send Debug: ", JR.str(emailInterface.getDebugInfo())), this, "send");
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
            {
                this.logUtil.put(JR.cat("Failed Email Send Debug: ", JR.str(emailInterface.getDebugInfo())), this, "send", e);
            }
            return false;
        }
        }
    }
}

