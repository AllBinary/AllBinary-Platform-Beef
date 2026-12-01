// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class ThreadPoolStrings
    {
        public String ADD_TASK;
        public String START_TASK;
        public String COMPLETE_TASK;
        public static ThreadPoolStrings instance;

        static this()
        {
            ThreadPoolStrings.instance = new ThreadPoolStrings();
        }

        public this()
        {
            this.jfields_ThreadPoolStrings();
        }

        public void jfields_ThreadPoolStrings()
        {
            this.ADD_TASK = "addTask";
            this.START_TASK = "Started Task: ";
            this.COMPLETE_TASK = "Completed Task: ";
        }
    

        public static ThreadPoolStrings getInstance()
        {
        return ThreadPoolStrings.instance;
        }
    }
}

