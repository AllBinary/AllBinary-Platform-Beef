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

    public interface TransformInfoInterface : TableMappingInterface
    {
        String log();
        void override_(HashMap hashMap);
        String getName();
        void setStoreName(String value);
        String getStoreName();
        String getObjectFile();
        Object getObject();
        AbPath getTemplateFilePath();
        String getTemplateFile();
        String getTemplate();
        AbPath getDataFilePath();
        String getDataFile();
        Document getDataDocument();
        void setName(String value);
        void setObjectFile(String value);
        void setObject(Object anyType);
        void setObjectConfigInterface(TransformInfoObjectConfigInterface transformInfoObjectConfigInterface);
        TransformInfoObjectConfigInterface getObjectConfigInterface();
        void setTemplateFile(String value);
        void setTemplate(String value);
        void setDataFile(String value);
        void setData(String value);
        void setChild();
        bool isChild();
    }
}

