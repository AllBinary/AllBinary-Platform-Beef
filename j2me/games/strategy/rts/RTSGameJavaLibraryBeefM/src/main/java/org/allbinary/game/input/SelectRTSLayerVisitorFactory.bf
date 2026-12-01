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

    public class SelectRTSLayerVisitorFactory : SelectRTSLayerVisitorFactoryInterface
    {
        public static SelectRTSLayerVisitorFactory instance;

        static this()
        {
            SelectRTSLayerVisitorFactory.instance = new SelectRTSLayerVisitorFactory();
        }
    

        public static SelectRTSLayerVisitorFactory getInstance()
        {
        return SelectRTSLayerVisitorFactory.instance;
        }
    

        public this()
        {
        }
    

        public virtual Visitor create(SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput)
        {
        return new SelectRTSLayerVisitor();
        }
    }
}

