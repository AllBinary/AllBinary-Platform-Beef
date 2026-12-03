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

    public class UserEmailEventHandler
    {
        public BasicArrayList emailVector;
        public EmailInfo emailInfo;
        public UserEmailEventNameData userEmailEventNameData;
    

        public this()
        {
        this.emailVector = new BasicArrayListD();
        }
    

        public virtual void receiveEmailInfo(UserEmailEventNameData userEmailEventNameData, EmailInfo emailInfo)
        {
        this.userEmailEventNameData = userEmailEventNameData;
        this.emailInfo = emailInfo;
        this.fireEmailEvent();
        }
    

        public virtual void addListener(BasicArrayList vector)
        {
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            UserEmailEventListenerInterface userEmailEventListenerInterface = ((UserEmailEventListenerInterface)(Object)(vector.get(index)));
            this.addListener(userEmailEventListenerInterface);
        }
        }
    

        public virtual void addListener(UserEmailEventListenerInterface emailEventListenerInterface)
        {
        this.emailVector.add(emailEventListenerInterface);
        }
    

        public virtual void removeListener(UserEmailEventListenerInterface emailEventListenerInterface)
        {
        this.emailVector.remove(emailEventListenerInterface);
        }
    

        public virtual void fireEmailEvent()
        {
        EmailEvent emailEvent = new EmailEvent(this, this.userEmailEventNameData, this.emailInfo, 0);
        int32 size = this.emailVector.size();
        for (int32 index = 0; index < size; index++)
        {
            UserEmailEventListenerInterface emailEventListenerInterface = ((UserEmailEventListenerInterface)(Object)(this.emailVector.get(index)));
            emailEventListenerInterface.onEmailSendRequest(emailEvent);
        }
        }
    }
}

