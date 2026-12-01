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

    public class AbPath
    {
        public CommonSeps commonSeps;
        public AbPathData abPathData;
        public PathUtil abPathUtil;
        public String EMPTY_STRING;
        public String schema;
        public String path;
        public String nameP;
        public bool hasSchemaP;
        public int32 numberOfSeps;
        public const String NETWORK_SEP = ":/";

        public void jfields_AbPath()
        {
            this.commonSeps = CommonSeps.getInstance();
            this.abPathData = AbPathData.getInstance();
            this.abPathUtil = PathUtil.getInstance();
            this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
            this.schema = this.EMPTY_STRING;
            this.path = this.EMPTY_STRING;
            this.nameP = this.EMPTY_STRING;
            this.hasSchemaP = false;
            this.numberOfSeps = 0;
        }
    

        public static AbPath createAbPath()
        {
        {
            String EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
            return new AbPath(EMPTY_STRING, EMPTY_STRING);
        }
        if (JR.jcatching)
        {
            JException ex = (JException)(JR.jcaught);
            { JR.Throw(new JRuntimeException()); return default; }
        }
        }
    

        public this(String aPath, String name)
        {
            this.jfields_AbPath();
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (!(stringValidationUtil.isEmpty(aPath)))
        {
            this.schema = this.getSchema(aPath);
            this.nameP = name;
            this.path = this.abPathUtil.adjustEnd(this.abPathUtil.adjust(this.getPathFromPath(aPath)));
        }
        else
        {
            this.init();
            if (!(stringValidationUtil.isEmpty(name)))
            {
                this.nameP = name;
            }
        }
        }
    

        public void init()
        {
        this.schema = this.EMPTY_STRING;
        this.setPath(this.abPathData.SEPARATOR);
        this.nameP = this.EMPTY_STRING;
        }
    

        public virtual String getSchema(String aPath)
        {
        int32 beginIndex = JString.indexOf(aPath, this.commonSeps.COLON);
        if (beginIndex >= 0)
        {
            this.hasSchemaP = true;
            return JString.substring(aPath, 0, beginIndex);
        }
        this.hasSchemaP = false;
        return this.EMPTY_STRING;
        }
    

        public virtual bool hasSchema()
        {
        return this.hasSchemaP;
        }
    

        public virtual String getPathFromPath(String aPath)
        {
        FilePathData filePathData = FilePathData.getInstance();
        String tempPath = aPath;
        if (!(this.hasSchema()))
        {
            tempPath = this.abPathUtil.adjustStart(tempPath);
        }
        else
        {
            int32 beginIndex = JString.indexOf(tempPath, this.commonSeps.COLON);
            if (beginIndex >= 0)
            {
                beginIndex++;
                while ((JString.charAt(tempPath, beginIndex) == this.abPathData.SEPARATORCHAR) || (JString.charAt(tempPath, beginIndex) == filePathData.SEPARATORCHAR))
                {
                    beginIndex++;
                    this.numberOfSeps++;
                    if (this.numberOfSeps > 2)
                    {
                        { JR.Throw(new JException("Should Not Have More Than Two Seps")); return default; }
                    }
                }
                tempPath = JString.substring(tempPath, beginIndex, JString.length(tempPath));
            }
        }
        return tempPath;
        }
    

        public virtual void setName(String name)
        {
        this.nameP = name;
        }
    

        public virtual String getName()
        {
        return this.nameP;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        if (this.hasSchema())
        {
            stringBuffer.append_(this.schema);
            stringBuffer.append_(AbPath.NETWORK_SEP);
        }
        stringBuffer.append_(this.getPath());
        stringBuffer.append_(this.nameP);
        return JR.toString(stringBuffer);
        }
    

        public virtual String toFileSystemString()
        {
        if (this.hasSchema())
        {
            FilePathData filePathData = FilePathData.getInstance();
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(this.schema);
            stringBuffer.append_(this.commonSeps.COLON);
            stringBuffer.append_(filePathData.PATH_START);
            stringBuffer.append_(FilePathUtil.adjust(this.getPath()));
            stringBuffer.append_(this.nameP);
            return JR.toString(stringBuffer);
        }
        else
        {
            return JR.cat(JR.str(FilePathUtil.adjust(this.getPath())), JR.str(this.nameP));
        }
        }
    

        public virtual String getPath()
        {
        return this.path;
        }
    

        public virtual void setPath(String path)
        {
        this.path = path;
        }
    }
}

