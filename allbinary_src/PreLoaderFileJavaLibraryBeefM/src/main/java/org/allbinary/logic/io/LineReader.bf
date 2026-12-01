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

    public class LineReader
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String fileName;
        public String string_;
        public int32 index;
        public AbFileInputStream idFile;
        public DataInputStream idData;

        public void jfields_LineReader()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.index = 0;
        }
    

        public this(String fileName)
        {
            this.jfields_LineReader();
        {
            int8[] bytes = new int8[100000];
            this.fileName = fileName;
            this.idFile = new AbFileInputStream(fileName);
            this.idFile.read(bytes);
            this.string_ = JString.newString(bytes);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(JR.cat("File: ", JR.str(fileName)), this, "LineReader", e);
            {
            }
        }
        }
    

        public virtual bool hasNext()
        {
        {
            int32 nextIndex = JString.indexOf(this.string_, CommonSeps.getInstance().NEW_LINE, this.index);
            if (nextIndex == (-1))
            {
                return false;
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "hasNext", e);
            {
            }
            return false;
        }
        }
    

        public virtual String next()
        {
        {
            int32 nextIndex = JString.indexOf(this.string_, CommonSeps.getInstance().NEW_LINE, this.index);
            if (nextIndex == (-1))
            {
                { JR.Throw(new JException("next() should have been called first")); return default; }
            }
            String temp = JString.substring(this.string_, this.index, nextIndex);
            this.index = nextIndex + 1;
            return temp;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "next", e);
            {
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

