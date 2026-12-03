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

    public class StoreAdminUserEmailEventHandlerSingletons
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public HashMap userEmailEventHandlerHashMap;
        public static StoreAdminUserEmailEventHandlerSingletons instance;

        static this()
        {
            StoreAdminUserEmailEventHandlerSingletons.instance = new StoreAdminUserEmailEventHandlerSingletons();
        }

        public void jfields_StoreAdminUserEmailEventHandlerSingletons()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.userEmailEventHandlerHashMap = StdUtil.getInstance().createHashMap();
        }
    

        public static StoreAdminUserEmailEventHandlerSingletons getInstance()
        {
        return StoreAdminUserEmailEventHandlerSingletons.instance;
        }
    

        public this()
        {
            this.jfields_StoreAdminUserEmailEventHandlerSingletons();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public virtual UserEmailEventHandler getInstance(UserEmailEventNameData userEmailEventNameData, AbeClientInformationInterface abeClientInformation, StoreFrontInterface storeFrontInterface)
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
            BasicArrayList userVector = UserEntityFactory.getInstance().getStoreManagers(storeFrontInterface);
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

