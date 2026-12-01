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

    public class EmailInfo
    {
        public LogUtil logUtil;
        public BasicEmailInfo basicEmailInfo;
        public String htmlAttachment;
        public String contentBase;

        public void jfields_EmailInfo()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(BasicEmailInfo basicEmailInfo)
        {
            this.jfields_EmailInfo();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.init(basicEmailInfo, null, null);
        }
    

        public this(BasicEmailInfo basicEmailInfo, String htmlAttachment, String contentBase)
        {
            this.jfields_EmailInfo();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.init(basicEmailInfo, null, null);
        }
    

        public void init(BasicEmailInfo basicEmailInfo, String htmlAttachment, String contentBase)
        {
        this.basicEmailInfo = basicEmailInfo;
        this.htmlAttachment = htmlAttachment;
        this.contentBase = contentBase;
        }
    

        public virtual BasicEmailInfo getBasicEmailInfo()
        {
        return this.basicEmailInfo;
        }
    

        public virtual String getHtmlAttachment()
        {
        return this.htmlAttachment;
        }
    

        public virtual String getContentBase()
        {
        return this.contentBase;
        }
    

        public override String toString()
        {
        return JR.cat("Email Info: \n ", JR.str(JR.toString(this.getBasicEmailInfo())));
        }
    }
}

