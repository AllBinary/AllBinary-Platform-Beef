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

    public interface InitInfoInterface
    {
        bool isTesting();
        String getTesting();
        String getTestHtmlPath();
        String getMainPath();
        void setTesting(String value);
        void setTestHtmlPath(AbPath value);
        void setMainPath(AbPath value);
        bool isTestingValid(String testing);
        bool isTestHtmlPathValid(AbPath value);
        bool isMainPathValid(AbPath value);
    }
}

