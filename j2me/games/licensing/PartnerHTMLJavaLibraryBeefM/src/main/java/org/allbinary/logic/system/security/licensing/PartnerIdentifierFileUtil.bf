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

    public class PartnerIdentifierFileUtil
    {
        public LogUtil logUtil;
        public String FILE_NAME;
        public static PartnerIdentifierFileUtil instance;

        static this()
        {
            PartnerIdentifierFileUtil.instance = new PartnerIdentifierFileUtil();
        }

        public this()
        {
            this.jfields_PartnerIdentifierFileUtil();
        }

        public void jfields_PartnerIdentifierFileUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.FILE_NAME = "partner.txt";
        }
    

        public static PartnerIdentifierFileUtil getInstance()
        {
        return PartnerIdentifierFileUtil.instance;
        }
    

        public virtual String get()
        {
        {
            ResourceUtil resourceUtil = ResourceUtil.getInstance();
            String partnerString = StringUtil.getInstance().EMPTY_STRING;
            return partnerString;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET, e);
            return StringUtil.getInstance().NULL_STRING;
        }
        }
    }
}

