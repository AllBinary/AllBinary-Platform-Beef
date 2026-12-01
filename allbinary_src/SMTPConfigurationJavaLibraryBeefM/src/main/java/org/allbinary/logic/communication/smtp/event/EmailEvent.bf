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

    public class EmailEvent : EventObject
    {
        public EmailInfo emailInfo;
        public UserEmailEventNameData userEmailEventNameData;
        public int32 attempts;
    

        public this(Object emailEventHandler, UserEmailEventNameData userEmailEventNameData, EmailInfo emailInfo, int32 attempts) : base(emailEventHandler)
        {
        
        this.userEmailEventNameData = userEmailEventNameData;
        this.emailInfo = emailInfo;
        }
    

        public virtual EmailInfo getEmailInfo()
        {
        return this.emailInfo;
        }
    

        public virtual int32 getAttempts()
        {
        return this.attempts;
        }
    

        public virtual void setAttempts(int32 attempts)
        {
        this.attempts = attempts;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("EmailEvent Log: \n");
        stringBuffer.append_("Event Name: ");
        stringBuffer.append_(JR.toString(this.userEmailEventNameData));
        stringBuffer.append_(JR.toString(this.getEmailInfo()));
        stringBuffer.append_("\nNumber of Attempts: ");
        stringBuffer.appendint(this.getAttempts());
        return JR.toString(stringBuffer);
        }
    }
}

