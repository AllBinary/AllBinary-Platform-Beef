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

    public class AbPathUtilOld
    {
        public LogUtil logUtil;
        public AbPathData abPathData;
        public FilePathData filePathData;
        public static AbPathUtilOld instance;
        public const int32 MIN = 4;

        static this()
        {
            AbPathUtilOld.instance = new AbPathUtilOld();
        }

        public void jfields_AbPathUtilOld()
        {
            this.logUtil = LogUtil.getInstance();
            this.abPathData = AbPathData.getInstance();
            this.filePathData = FilePathData.getInstance();
        }
    

        public static AbPathUtilOld getInstance()
        {
        return AbPathUtilOld.instance;
        }
    

        public this()
        {
            this.jfields_AbPathUtilOld();
        }
    

        public virtual String getExtension(AbFilePath abFilePath)
        {
        return this.getExtension(JR.toString(abFilePath));
        }
    

        public virtual String getExtension(AbPath abPath)
        {
        return this.getExtension(JR.toString(abPath));
        }
    

        public virtual String getExtension(String filePath)
        {
        if (JString.length(filePath) < AbPathUtilOld.MIN)
        {
            { JR.Throw(new JException("Could not be a file path since its less that 4 characters")); return default; }
        }
        int32 beginIndex = JString.length(filePath) - AbPathUtilOld.MIN;
        String extension_ = JString.substring(filePath, beginIndex + 1);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("FileExtension: ", JR.str(extension_)), this, "getExtension()");
        }
        return extension_;
        }
    

        public virtual String getWithoutExtension(AbFilePath abFilePath)
        {
        return this.getWithoutExtension(JR.toString(abFilePath));
        }
    

        public virtual String getWithoutExtension(AbPath abPath)
        {
        return this.getWithoutExtension(JR.toString(abPath));
        }
    

        public virtual String getWithoutExtension(String filePath)
        {
        if (JString.length(filePath) < AbPathUtilOld.MIN)
        {
            { JR.Throw(new JException("Could not be a file path since its less that 4 characters")); return default; }
        }
        int32 endIndex = JString.length(filePath) - AbPathUtilOld.MIN;
        String pathWithoutExtension = JString.substring(filePath, 0, endIndex);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("FileWithoutExtension: ", JR.str(pathWithoutExtension)), this, "getWithoutExtension()");
        }
        return pathWithoutExtension;
        }
    

        public virtual bool isValid(String path)
        {
        if (this.isValidStart(path))
        {
            if (this.isValidEnd(path))
            {
                return true;
            }
        }
        return false;
        }
    

        public bool isValidStart(String path)
        {
        if (JString.charAt(path, 0) == this.abPathData.SEPARATORCHAR)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public bool isValidEnd(String path)
        {
        if (StringValidationUtil.getInstance().isEmpty(path))
        {
            return false;
        }
        if (JString.charAt(path, JString.length(path) - 1) == this.abPathData.SEPARATORCHAR)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual String adjustStart(String path)
        {
            var path = path;
        if (!(this.isValidStart(path)))
        {
            path = JR.cat(JR.str(this.abPathData.SEPARATOR), JR.str(path));
        }
        return path;
        }
    

        public virtual String adjustEnd(String path)
        {
            var path = path;
        if (!(this.isValidEnd(path)))
        {
            path = JR.cat(JR.str(path), JR.str(this.abPathData.SEPARATOR));
        }
        return path;
        }
    

        public virtual String adjust(String path)
        {
            var path = path;
        if (StringValidationUtil.getInstance().isEmpty(path))
        {
            return this.abPathData.SEPARATOR;
        }
        if (JString.indexOf(path, "\\") >= 0)
        {
            path = JString.replace(path, ((char16)'\\'), this.abPathData.SEPARATORCHAR);
        }
        return path;
        }
    

        public virtual String getNameFromPath(String categoryPath)
        {
        int32 endIndex = JString.lastIndexOf(categoryPath, this.abPathData.SEPARATOR);
        if (endIndex < 0)
        {
            endIndex = JString.lastIndexOf(categoryPath, (int32)(this.filePathData.SEPARATORCHAR));
        }
        if (endIndex < 0)
        {
            return categoryPath;
        }
        if (JString.length(categoryPath) == (endIndex + 1))
        {
            String categoryName = JString.substring(categoryPath, 0, endIndex);
            return this.getNameFromPath(categoryName);
        }
        else
        {
            String categoryName = JString.substring(categoryPath, endIndex + 1);
            return categoryName;
        }
        }
    

        public virtual AbPath removeNameFromPath(String categoryPath)
        {
        int32 endIndex = JString.lastIndexOf(categoryPath, this.abPathData.SEPARATOR);
        if (endIndex < 0)
        {
            endIndex = JString.lastIndexOf(categoryPath, (int32)(this.filePathData.SEPARATORCHAR));
        }
        if (endIndex < 0)
        {
            return AbPath.createAbPath();
        }
        if (JString.length(categoryPath) == (endIndex + 1))
        {
            return this.removeNameFromPath(JString.substring(categoryPath, 0, endIndex - 1));
        }
        else
        {
            String categoryName = JString.substring(categoryPath, 0, endIndex);
            return new AbPath(categoryName, StringUtil.getInstance().EMPTY_STRING);
        }
        }
    }
}

