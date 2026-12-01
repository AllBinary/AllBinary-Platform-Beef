// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class AbPathUtil
    {
        public AbPath NO_ABPATH;
        public static AbPathUtil instance;

        static this()
        {
            AbPathUtil.instance = new AbPathUtil();
        }

        public this()
        {
            this.jfields_AbPathUtil();
        }

        public void jfields_AbPathUtil()
        {
            this.NO_ABPATH = AbPath.createAbPath();
        }
    

        public static AbPathUtil getInstance()
        {
        return AbPathUtil.instance;
        }
    }
}

