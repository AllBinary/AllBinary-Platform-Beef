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

    public class TransformInfoRequestHelper : ModifyTable
    {
        public LogUtil logUtil;
        public TransformInfoHttpInterface transformInfoInterface;

        public void jfields_TransformInfoRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap propertiesHashMap, PageContext pageContext)
        {
            this.jfields_TransformInfoRequestHelper();
        this.transformInfoInterface = new TransformInfoHttpStoreNoManipulation(propertiesHashMap, pageContext);
        }
    

        public override String update()
        {
        {
            String success = "Updated Successfully";
            HashMap hashMapData = this.transformInfoInterface.toHashMap();
            TransformInfoEntityBuilder.getInstance().update(hashMapData);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "update()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to update storefronts table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error;
        }
        }
    

        public override String insert()
        {
        {
            String success = "Added TransformInfo Successfully";
            BasicArrayList values = this.transformInfoInterface.toVector();
            TransformInfoEntityBuilder.getInstance().insert(values);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "insert()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to add storefronts table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insert()", e);
            }
            return error;
        }
        }
    

        public override String delete_()
        {
        {
            String success = "Delete Successfully";
            TransformInfoEntityBuilder.getInstance().delete_(((String)(Object)(this.transformInfoInterface.getKey())));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "delete()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to delete storefronts table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e);
            }
            return error;
        }
        }
    }
}

