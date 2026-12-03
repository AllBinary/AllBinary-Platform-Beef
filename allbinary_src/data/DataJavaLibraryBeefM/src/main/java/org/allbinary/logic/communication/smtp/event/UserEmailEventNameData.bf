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

    public class UserEmailEventNameData
    {
        public int32 eventNameId;
        public String eventHandlerName;
        public static HashMap userNameEvenNameHashMap;
        public static int32 nextId;
        public static UserEmailEventNameData INSTALLER;
        public static UserEmailEventNameData EXCEPTION;
        public static UserEmailEventNameData LOGGEDEXCEPTION;
        public static UserEmailEventNameData ERROR;
        public static UserEmailEventNameData OUTOFMEMORY;
        public static UserEmailEventNameData ADMINGENERATINGSTATICPAGES;
        public static UserEmailEventNameData STOREERROROCCURRED;
        public static UserEmailEventNameData STOREOUTOFMEMORY;
        public static UserEmailEventNameData STORECREATED;
        public static UserEmailEventNameData STOREOPENED;
        public static UserEmailEventNameData STORECLOSED;
        public static UserEmailEventNameData STOREGENERATINGSTATICPAGES;
        public static UserEmailEventNameData PRODUCTISOUT;
        public static UserEmailEventNameData PRODUCTISAVAILABLE;
        public static UserEmailEventNameData PRODUCTISOLD;
        public static UserEmailEventNameData PRODUCTISONSALE;
        public static UserEmailEventNameData PRODUCTSALEISOVER;
        public static UserEmailEventNameData ORDERPREPROCESSING;
        public static UserEmailEventNameData ORDERPROCESSING;
        public static UserEmailEventNameData ORDERCANCELLED;
        public static UserEmailEventNameData ORDERPARTIALLYSHIPPED;
        public static UserEmailEventNameData ORDERSHIPPED;
        public static UserEmailEventNameData QUOTEREQUEST;
        public static UserEmailEventNameData NEWPASSWORD;

        static this()
        {
            UserEmailEventNameData.userNameEvenNameHashMap = StdUtil.getInstance().createHashMap();
            UserEmailEventNameData.nextId = 0;
            UserEmailEventNameData.INSTALLER = new UserEmailEventNameData("Installer");
            UserEmailEventNameData.EXCEPTION = new UserEmailEventNameData("Exception");
            UserEmailEventNameData.LOGGEDEXCEPTION = new UserEmailEventNameData("Logged Exception");
            UserEmailEventNameData.ERROR = new UserEmailEventNameData("Error");
            UserEmailEventNameData.OUTOFMEMORY = new UserEmailEventNameData("Out Of Memory Error");
            UserEmailEventNameData.ADMINGENERATINGSTATICPAGES = new UserEmailEventNameData("Admin Generating Static Pages");
            UserEmailEventNameData.STOREERROROCCURRED = new UserEmailEventNameData("Store Error Occurred");
            UserEmailEventNameData.STOREOUTOFMEMORY = new UserEmailEventNameData("Store Out Of Memory Error");
            UserEmailEventNameData.STORECREATED = new UserEmailEventNameData("Store Created");
            UserEmailEventNameData.STOREOPENED = new UserEmailEventNameData("Store Opened");
            UserEmailEventNameData.STORECLOSED = new UserEmailEventNameData("Store Closed");
            UserEmailEventNameData.STOREGENERATINGSTATICPAGES = new UserEmailEventNameData("Store Generating Static Pages");
            UserEmailEventNameData.PRODUCTISOUT = new UserEmailEventNameData("Product Is Out");
            UserEmailEventNameData.PRODUCTISAVAILABLE = new UserEmailEventNameData("Product Is Available");
            UserEmailEventNameData.PRODUCTISOLD = new UserEmailEventNameData("Product Is Old");
            UserEmailEventNameData.PRODUCTISONSALE = new UserEmailEventNameData("Product Is On Sale");
            UserEmailEventNameData.PRODUCTSALEISOVER = new UserEmailEventNameData("Product Sale Is Over");
            UserEmailEventNameData.ORDERPREPROCESSING = new UserEmailEventNameData(OrderHistoryData.PREPROCESSING);
            UserEmailEventNameData.ORDERPROCESSING = new UserEmailEventNameData(OrderHistoryData.PROCESSING);
            UserEmailEventNameData.ORDERCANCELLED = new UserEmailEventNameData(OrderHistoryData.CANCELLED);
            UserEmailEventNameData.ORDERPARTIALLYSHIPPED = new UserEmailEventNameData(OrderHistoryData.PARTIALLYSHIPPED);
            UserEmailEventNameData.ORDERSHIPPED = new UserEmailEventNameData(OrderHistoryData.SHIPPED);
            UserEmailEventNameData.QUOTEREQUEST = new UserEmailEventNameData("Quote Request");
            UserEmailEventNameData.NEWPASSWORD = new UserEmailEventNameData("New Password");
        }
    

        public this(String eventHandlerName)
        {
        this.eventHandlerName = eventHandlerName;
        this.initNextId();
        UserEmailEventNameData.userNameEvenNameHashMap.put(this.eventHandlerName, this);
        }
    

        public void initNextId()
        {
        this.eventNameId = UserEmailEventNameData.nextId;
        UserEmailEventNameData.nextId++;
        }
    

        public virtual bool isEvent(String userEmailEventNameString)
        {
        return UserEmailEventNameData.userNameEvenNameHashMap.containsKey(userEmailEventNameString);
        }
    

        public static UserEmailEventNameData getInstance(String userEmailEventNameString)
        {
        UserEmailEventNameData userEmailEventNameData = ((UserEmailEventNameData)(Object)(UserEmailEventNameData.userNameEvenNameHashMap.get(userEmailEventNameString)));
        if (userEmailEventNameData == null)
        {
            { JR.Throw(new JException()); return default; }
        }
        else
        {
            return userEmailEventNameData;
        }
        }
    

        public override String toString()
        {
        return this.eventHandlerName;
        }
    }
}

