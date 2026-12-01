// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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

    public class CapitalEventHandlerFactory
    {
        public static CapitalEventHandler[] capitalEventHandlerArray;

        static this()
        {
            CapitalEventHandlerFactory.capitalEventHandlerArray = new CapitalEventHandler[10];
            {
        for (int32 index = ((int32)CapitalEventHandlerFactory.capitalEventHandlerArray.Count) - 1; index >= 0; index--)
        {
            CapitalEventHandlerFactory.capitalEventHandlerArray[index] = new CapitalEventHandler();
        }
            }
        }

        public this()
        {
        }
    
    

        public static CapitalEventHandler getInstance(Group groupInterface)
        {
        int32 groupId = ((int32)(groupInterface.getGroupId()));
        return CapitalEventHandlerFactory.capitalEventHandlerArray[groupId];
        }
    

        public static void removeAll()
        {
        for (int32 index = ((int32)CapitalEventHandlerFactory.capitalEventHandlerArray.Count) - 1; index >= 0; index--)
        {
            CapitalEventHandlerFactory.capitalEventHandlerArray[index].removeAllListeners();
        }
        }
    }
}

