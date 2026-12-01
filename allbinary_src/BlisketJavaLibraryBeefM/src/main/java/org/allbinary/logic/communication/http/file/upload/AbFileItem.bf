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

    public class AbFileItem : FileItem
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String name;
        public String fieldName;
        public int8[] byteArray;

        public void jfields_AbFileItem()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(String name, String fieldName, int8[] byteArray)
        {
            this.jfields_AbFileItem();
        this.name = name;
        this.fieldName = fieldName;
        this.byteArray = byteArray;
        }
    

        public virtual InputStream getInputStream()
        {
        { JR.Throw(new JIOException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    

        public virtual String getContentType()
        {
        return null;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual bool isInMemory()
        {
        return true;
        }
    

        public virtual int64 getSize()
        {
        return ((int32)this.byteArray.Count);
        }
    

        public virtual int8[] get()
        {
        return this.byteArray;
        }
    

        public virtual String getString(String encoding)
        {
        return JString.newString(this.byteArray, encoding);
        }
    

        public virtual String getString()
        {
        {
            return FileItemUtil.getInstance().getString(this.byteArray);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getString", e);
            }
            return StringUtil.getInstance().EMPTY_STRING;
        }
        }
    

        public virtual void write(File file)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual void write(AbFile file)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual void delete_()
        {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, "delete()");
        }
    

        public virtual String getFieldName()
        {
        return this.fieldName;
        }
    

        public virtual void setFieldName(String name)
        {
        this.fieldName = name;
        }
    

        public virtual bool isFormField()
        {
        if (StringValidationUtil.getInstance().isEmpty(this.fieldName))
        {
            return false;
        }
        else
        {
            return true;
        }
        }
    

        public virtual void setFormField(bool state)
        {
        }
    

        public virtual OutputStream getOutputStream()
        {
        { JR.Throw(new JIOException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    

        public virtual FileItemHeaders getHeaders()
        {
        { JR.Throw(new JRuntimeException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    

        public virtual void setHeaders(FileItemHeaders fih)
        {
        { JR.Throw(new JRuntimeException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    }
}

