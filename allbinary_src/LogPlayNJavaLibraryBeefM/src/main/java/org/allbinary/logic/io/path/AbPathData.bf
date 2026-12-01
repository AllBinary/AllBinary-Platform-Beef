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

    public class AbPathData
    {
        public String EXTENSION_SEP;
        public char16 SEPARATORCHAR;
        public String SEPARATOR;
        public static AbPathData instance;

        static this()
        {
            AbPathData.instance = new AbPathData();
        }

        public void jfields_AbPathData()
        {
            this.EXTENSION_SEP = CommonSeps.getInstance().PERIOD;
            this.SEPARATORCHAR = ((char16)'/');
            this.SEPARATOR = CommonSeps.getInstance().FORWARD_SLASH;
        }
    

        public static AbPathData getInstance()
        {
        return AbPathData.instance;
        }
    

        public this()
        {
            this.jfields_AbPathData();
        }
    

        public virtual int32 getExtensionIndex(String filePath)
        {
        int32 indexOfFileExtensionDelmiter = JString.lastIndexOf(filePath, this.EXTENSION_SEP);
        int32 indexOfLatDelimiter = JString.lastIndexOf(filePath, (int32)(this.SEPARATORCHAR));
        if (indexOfFileExtensionDelmiter < 0)
        {
            return -1;
        }
        if (indexOfFileExtensionDelmiter < indexOfLatDelimiter)
        {
            return -1;
        }
        return indexOfFileExtensionDelmiter;
        }
    

        public virtual String getExtensionWithDot(String filePath)
        {
        int32 indexOfFileExtensionDelmiter = this.getExtensionIndex(filePath);
        String extension_ = StringUtil.getInstance().EMPTY_STRING;
        if (indexOfFileExtensionDelmiter >= 0)
        {
            extension_ = JString.substring(filePath, indexOfFileExtensionDelmiter);
        }
        return extension_;
        }
    

        public virtual String getExtension(String filePath)
        {
        int32 indexOfFileExtensionDelmiter = this.getExtensionIndex(filePath);
        String extension_ = StringUtil.getInstance().EMPTY_STRING;
        if (indexOfFileExtensionDelmiter >= 0)
        {
            extension_ = JString.substring(filePath, indexOfFileExtensionDelmiter + 1);
        }
        return extension_;
        }
    

        public virtual String getNameFromPath(String path)
        {
        int32 endIndex = JString.lastIndexOf(path, (int32)(this.SEPARATORCHAR));
        if (endIndex < 0)
        {
            endIndex = JString.lastIndexOf(path, FilePathData.getInstance().SEPARATORCHAR);
        }
        if (endIndex < 0)
        {
            return path;
        }
        if (JString.length(path) == (endIndex + 1))
        {
            String categoryName = JString.substring(path, 0, endIndex);
            return this.getNameFromPath(categoryName);
        }
        else
        {
            String categoryName = JString.substring(path, endIndex + 1);
            return categoryName;
        }
        }
    

        public virtual String removeNameFromPath(String path)
        {
        int32 endIndex = JString.lastIndexOf(path, (int32)(this.SEPARATORCHAR));
        if (endIndex < 0)
        {
            endIndex = JString.lastIndexOf(path, FilePathData.getInstance().SEPARATORCHAR);
        }
        if (endIndex < 0)
        {
            return StringUtil.getInstance().EMPTY_STRING;
        }
        if (JString.length(path) == (endIndex + 1))
        {
            return this.removeNameFromPath(JString.substring(path, 0, endIndex - 1));
        }
        else
        {
            String pathWithoutName = JString.substring(path, 0, endIndex);
            return pathWithoutName;
        }
        }
    }
}

