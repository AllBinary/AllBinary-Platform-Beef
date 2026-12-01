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

    public class PathUtil
    {
        public AbPathData abPathData;
        public FilePathData filePathData;
        public static PathUtil instance;

        static this()
        {
            PathUtil.instance = new PathUtil();
        }

        public void jfields_PathUtil()
        {
            this.abPathData = AbPathData.getInstance();
            this.filePathData = FilePathData.getInstance();
        }
    

        public static PathUtil getInstance()
        {
        return PathUtil.instance;
        }
    

        public this()
        {
            this.jfields_PathUtil();
        }
    

        public virtual String getExtensionWithAbFilePath(AbFilePath abFilePath)
        {
        return this.abPathData.getExtension(JR.toString(abFilePath));
        }
    

        public virtual String getExtensionWithAbPath(AbPath abPath)
        {
        return this.abPathData.getExtension(JR.toString(abPath));
        }
    

        public virtual String getWithoutExtensionWithAbFilePath(AbFilePath abFilePath)
        {
        return this.getWithoutExtension(JR.toString(abFilePath));
        }
    

        public virtual String getWithoutExtensionWithAbPath(AbPath abPath)
        {
        return this.getWithoutExtension(JR.toString(abPath));
        }
    

        public virtual String getWithoutExtension(String filePath)
        {
        int32 indexOfFileExtensionDelmiter = this.abPathData.getExtensionIndex(filePath);
        String pathWithoutExtension = filePath;
        if (indexOfFileExtensionDelmiter >= 0)
        {
            pathWithoutExtension = JString.substring(filePath, 0, indexOfFileExtensionDelmiter);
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
        if ((JString.charAt(path, 0) == this.abPathData.SEPARATORCHAR) || (JString.charAt(path, 0) == ((char16)'.')))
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
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (stringValidationUtil.isEmpty(path))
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
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (stringValidationUtil.isEmpty(path))
        {
            return this.abPathData.SEPARATOR;
        }
        if (JString.indexOf(path, "\\") >= 0)
        {
            path = JString.replace(path, ((char16)'\\'), this.abPathData.SEPARATORCHAR);
        }
        return path;
        }
    

        public virtual AbPath removeNameFromPath(String path)
        {
        int32 endIndex = JString.lastIndexOf(path, this.abPathData.SEPARATOR);
        if (endIndex < 0)
        {
            endIndex = JString.lastIndexOf(path, (int32)(this.filePathData.SEPARATORCHAR));
        }
        if (endIndex < 0)
        {
            return AbPath.createAbPath();
        }
        if (JString.length(path) == (endIndex + 1))
        {
            return this.removeNameFromPath(JString.substring(path, 0, endIndex - 1));
        }
        else
        {
            String pathWithoutName = JString.substring(path, 0, endIndex);
            return new AbPath(pathWithoutName, StringUtil.getInstance().EMPTY_STRING);
        }
        }
    }
}

