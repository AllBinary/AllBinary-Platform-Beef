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

    public class DisplayPointScalar
    {
        public static DisplayPointScalar instance;

        static this()
        {
            DisplayPointScalar.instance = new DisplayPointScalar();
        }
    

        public static DisplayPointScalar getInstance()
        {
        return DisplayPointScalar.instance;
        }
    

        public this()
        {
        }
    

        public virtual int32 processX(int32 value)
        {
        return value;
        }
    

        public virtual int32 processY(int32 value)
        {
        return value;
        }
    

        public virtual GPoint process(GPoint point)
        {
        return point;
        }
    }
}

