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

    public class AdminUserEmailEventHandlerSingletons
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public HashMap userEmailEventHandlerHashMap;
        public static AdminUserEmailEventHandlerSingletons instance;

        static this()
        {
            AdminUserEmailEventHandlerSingletons.instance = new AdminUserEmailEventHandlerSingletons();
        }

        public void jfields_AdminUserEmailEventHandlerSingletons()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.userEmailEventHandlerHashMap = StdUtil.getInstance().createHashMap();
        }
    

        public static AdminUserEmailEventHandlerSingletons getInstance()
        {
        return AdminUserEmailEventHandlerSingletons.instance;
        }
    

        public this()
        {
            this.jfields_AdminUserEmailEventHandlerSingletons();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public virtual UserEmailEventHandler getInstance(AbeClientInformationInterface abeClientInformation, UserEmailEventNameData userEmailEventNameData)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.GET_INSTANCE);
        }
        UserEmailEventHandler userEmailEventHandler = ((UserEmailEventHandler)(Object)(this.userEmailEventHandlerHashMap.get(userEmailEventNameData)));
        if (userEmailEventHandler == null)
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
            {
                this.logUtil.putF("Creating New Named UserEmailEventHandler", this, this.commonStrings.GET_INSTANCE);
            }
            BasicArrayList userVector = UserEntityFactory.getInstance().getAdministrators();
            UserEmailEventHandler newUserEmailEventHandler = EmailEventHandlerUtil.getInstance().getEventHandler(abeClientInformation, userEmailEventNameData, userVector);
            this.userEmailEventHandlerHashMap.put(userEmailEventNameData, newUserEmailEventHandler);
            return newUserEmailEventHandler;
        }
        else
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
            {
                this.logUtil.putF("Returning existing UserEmailEventHandler", this, this.commonStrings.GET_INSTANCE);
            }
            return userEmailEventHandler;
        }
        }
    }
}

