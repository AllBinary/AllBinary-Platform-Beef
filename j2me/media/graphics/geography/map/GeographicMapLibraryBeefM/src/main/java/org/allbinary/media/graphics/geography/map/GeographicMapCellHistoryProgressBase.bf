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

    public class GeographicMapCellHistoryProgressBase
    {
        public static GeographicMapCellHistoryProgressBase instance;

        static this()
        {
            GeographicMapCellHistoryProgressBase.instance = new GeographicMapCellHistoryProgressBase();
        }
    

        public static GeographicMapCellHistoryProgressBase getInstance()
        {
        return GeographicMapCellHistoryProgressBase.instance;
        }
    

        public this()
        {
        }
    

        public virtual void init()
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual bool isAnyProgress()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

