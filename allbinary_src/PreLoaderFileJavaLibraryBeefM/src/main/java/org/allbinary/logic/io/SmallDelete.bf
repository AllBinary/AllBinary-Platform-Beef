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

    public class SmallDelete
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String fileName;
        public String string_;

        public void jfields_SmallDelete()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(String fileName)
        {
            this.jfields_SmallDelete();
        this.fileName = fileName;
        this.string_ = AbFileSystem.getInstance().readAsString(fileName);
        }
    

        public virtual bool deleteAtStart(String start, String end)
        {
        {
            int32 beginIndex = 0;
            int32 endIndex = 0;
            beginIndex = JString.indexOf(this.string_, start);
            endIndex = JString.indexOf(this.string_, end);
            if (((((endIndex > beginIndex) && (beginIndex >= 0)) && (endIndex >= 0)) && (beginIndex < 10)) && (endIndex < 525))
            {
                String text = JString.substring(this.string_, endIndex, JString.length(this.string_));
                FileOutputStream idFile = new FileOutputStream(this.fileName);
                DataOutputStream idOutData = new DataOutputStream(idFile);
                idOutData.writeBytes(text);
                return true;
            }
            return false;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "deleteAtStart", e);
            }
            return false;
        }
        }
    

        public virtual bool deleteBetween(String start, String end, String newText)
        {
        {
            int32 beginIndex = 0;
            int32 endIndex = 0;
            beginIndex = JString.indexOf(this.string_, start);
            endIndex = JString.indexOf(this.string_, end);
            if (((((endIndex > beginIndex) && (beginIndex >= 0)) && (endIndex >= 0)) && (beginIndex < 50)) && (endIndex < 425))
            {
                String newStart = JString.substring(this.string_, 0, beginIndex);
                String text = JString.substring(this.string_, endIndex + JString.length(end), JString.length(this.string_));
                FileOutputStream idFile = new FileOutputStream(this.fileName);
                DataOutputStream idOutData = new DataOutputStream(idFile);
                idOutData.writeBytes(JR.cat(JR.cat(JR.str(newStart), JR.str(newText)), JR.str(text)));
                return true;
            }
            return false;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "deleteAtStart", e);
            }
            return false;
        }
        }
    }
}

