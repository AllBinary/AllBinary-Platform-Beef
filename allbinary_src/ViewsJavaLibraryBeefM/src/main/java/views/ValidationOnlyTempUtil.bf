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

    public class ValidationOnlyTempUtil
    {
        public LogUtil logUtil;
        public static ValidationOnlyTempUtil instance;

        static this()
        {
            ValidationOnlyTempUtil.instance = new ValidationOnlyTempUtil();
        }

        public void jfields_ValidationOnlyTempUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static ValidationOnlyTempUtil getInstance()
        {
        return ValidationOnlyTempUtil.instance;
        }
    

        public this()
        {
            this.jfields_ValidationOnlyTempUtil();
        }
    

        public virtual String view(ValidationComponentInterface validationComponentInterface)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("View Name: ", JR.str(validationComponentInterface.getTransformInfoInterface().getName())), this, "view()");
            }
            return StringUtil.getInstance().EMPTY_STRING;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(commonStrings.EXCEPTION, this, "view()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

