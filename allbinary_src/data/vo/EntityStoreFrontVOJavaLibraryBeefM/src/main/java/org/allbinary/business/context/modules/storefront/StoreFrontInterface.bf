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

    public interface StoreFrontInterface : TableMappingInterface
    {
        Object isNameValid();
        Object isValid();
        String nameValidationInfo();
        String validationInfo();
        String getTestHtmlPath();
        String getCurrentHostName();
        String getCurrentHostNamePath();
        String getCurrentHomeHostName();
        String getCurrentHomeHostNamePath();
        String getName();
        String getBasketName();
        String getHomeHostName();
        String getHomeHostNamePath();
        String getHostName();
        String getHostNamePath();
        String getTestHomeHostName();
        String getTestHomeHostNamePath();
        String getTestHostName();
        String getTestHostNamePath();
        String getStaticPath();
        String getCategoryPath();
        BasicArrayList getSubStores();
        String getTagLocation();
        String getPackageLocation();
        String getInventoryControl();
        ContextConfigurationInterface getContextConfigurationInterface();
        void setContextConfigurationInterface(ContextConfigurationInterface contextConfigurationInterface);
        String getFtp();
        String getFtpPath();
        String getFtpUserName();
        String getFtpPassword();
        String getTestFtp();
        String getTestFtpPath();
        String getTestFtpUserName();
        String getTestFtpPassword();
        String getTimeCreated();
        String getLastModified();
        void setName(String value);
        void setBasketName(String value);
        void setHomeHostName(String value);
        void setHomeHostNamePath(String value);
        void setHostName(String value);
        void setHostNamePath(String value);
        void setTestHomeHostName(String value);
        void setTestHomeHostNamePath(String value);
        void setTestHostName(String value);
        void setTestHostNamePath(String value);
        void setImagePath(String value);
        void setStaticPath(String value);
        void setCategoryPath(String value);
        void setPackageLocation(String value);
        void setInventoryControl(String value);
        void setFtp(String value);
        void setFtpPath(String value);
        void setFtpUserName(String value);
        void setFtpPassword(String value);
        void setTestFtp(String value);
        void setTestFtpPath(String value);
        void setTestFtpUserName(String value);
        void setTestFtpPassword(String value);
        void setTimeCreated(String value);
        void setLastModified(String value);
        void install(int32 current, int32 total);
    }
}

