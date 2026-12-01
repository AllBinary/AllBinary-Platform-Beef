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

    public class SmallInsert
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String fileName;
        public String string_;

        public void jfields_SmallInsert()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(String fileName)
        {
            this.jfields_SmallInsert();
        this.fileName = fileName;
        this.string_ = AbFileSystem.getInstance().readAsString(fileName);
        }
    

        public virtual bool atBeginning(String text)
        {
        {
            FileOutputStream idFile = new FileOutputStream(this.fileName);
            DataOutputStream idOutData = new DataOutputStream(idFile);
            idOutData.writeBytes(JR.cat(JR.str(text), JR.str(this.string_)));
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insertAtBeginning", e);
            }
            return false;
        }
        }
    

        public virtual bool after(String text, String after)
        {
        {
            int32 index = JString.indexOf(this.string_, after);
            if (index < 0)
            {
                JSystem.out_.println(JR.cat(JR.cat(JR.cat("No such start: ", JR.str(after)), " in: "), JR.str(this.string_)));
                return false;
            }
            index = index + JString.length(after);
            String start = JString.substring(this.string_, 0, index);
            String end = JString.substring(this.string_, index + 1, JString.length(this.string_));
            FileOutputStream idFile = new FileOutputStream(this.fileName);
            DataOutputStream idOutData = new DataOutputStream(idFile);
            idOutData.writeBytes(JR.cat(JR.cat(JR.str(start), JR.str(text)), JR.str(end)));
            idOutData.close();
            idFile.close();
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "after", e);
            }
            return false;
        }
        }
    

        public virtual bool atEnd(String text)
        {
        {
            FileOutputStream idFile = new FileOutputStream(this.fileName);
            DataOutputStream idOutData = new DataOutputStream(idFile);
            idOutData.writeBytes(JR.cat(JR.str(this.string_), JR.str(text)));
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insertAtEnd", e);
            }
            return false;
        }
        }
    }
}

