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

    public class TransformInfoProperties
    {
        public String name;
        public String label;
        public String description;
        public String objectFileName;
        public String objectConfigFileName;
        public String templateFileName;
    

        public this(String name, String label, String description, String objectFileName, String objectConfigFileName, String templateFileName)
        {
        this.name = name;
        this.label = label;
        this.description = description;
        this.objectFileName = objectFileName;
        this.templateFileName = templateFileName;
        this.objectConfigFileName = objectConfigFileName;
        }
    

        public virtual void setName(String value)
        {
        this.name = value;
        }
    

        public virtual void setDescription(String value)
        {
        this.description = value;
        }
    

        public virtual void setViewFile(String value)
        {
        this.objectFileName = value;
        }
    

        public virtual void setTemplateFile(String value)
        {
        this.templateFileName = value;
        }
    

        public virtual void setObjectConfigFile(String value)
        {
        this.objectConfigFileName = value;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual String getLabel()
        {
        return this.label;
        }
    

        public virtual String getDescription()
        {
        return this.description;
        }
    

        public virtual String getViewFile()
        {
        return this.objectFileName;
        }
    

        public virtual String getTemplateFile()
        {
        return this.templateFileName;
        }
    

        public virtual String getObjectConfigFile()
        {
        return this.objectConfigFileName;
        }
    }
}

