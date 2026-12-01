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

    public interface CategoryInterface : TableMappingInterface, ValidationInterface
    {
        BasicArrayList getChildNodes();
        bool addChildProperty(CategoryPropertiesInterface categoryPropertiesInterface);
        bool addChild(CategoryInterface categoryInterface);
        bool removeChild(CategoryInterface categoryInterface);
        bool isLeaf();
        CategoryPropertiesInterface getProperties();
        void setProperties(CategoryPropertiesInterface categoryPropertiesInterface);
        CategoryHierarchyInterface getHierarchy();
        void setHierarchy(CategoryHierarchyInterface categoryHierarchyInterface);
        AbPath getPath();
        AbPath getFilePath();
        AbPath getWebAppPath();
        AbPath getRootFilePath();
        void log();
    }
}

