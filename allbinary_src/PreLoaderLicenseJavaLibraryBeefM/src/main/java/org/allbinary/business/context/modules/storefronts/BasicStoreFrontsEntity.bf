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

    public class BasicStoreFrontsEntity : InitSql
    {
        public LogUtil logUtil;
        public String tableName;

        public void jfields_BasicStoreFrontsEntity()
        {
            this.logUtil = LogUtil.getInstance();
            this.tableName = "storefronts";
        }
    

        public this() : base(new UserDbInitInfo())
        {
            this.jfields_BasicStoreFrontsEntity();
        
        this.setTable(this.tableName);
        }
    

        public virtual BasicStoreFrontInterface getStoreFrontInterface(String name)
        {
        HashMap keysAndValues = StdUtil.getInstance().createHashMap();
        keysAndValues.put(StoreFrontData.getInstance().NAME, name);
        HashMap storeHashMap = base.getRow(keysAndValues);
        if (storeHashMap == null)
        {
            { JR.Throw(new JException(JR.cat("No Such Store: ", JR.str(name)))); return default; }
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR))
        {
            this.logUtil.putF(JR.cat("StoreFront: ", JR.str(JR.toString(storeHashMap))), this, "getStore()");
        }
        return ((BasicStoreFrontInterface)(Object)(new BasicStoreFront(storeHashMap)));
        }
    }
}

