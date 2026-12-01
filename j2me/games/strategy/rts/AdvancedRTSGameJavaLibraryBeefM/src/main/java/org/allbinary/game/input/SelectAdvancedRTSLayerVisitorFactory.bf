// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class SelectAdvancedRTSLayerVisitorFactory : SelectRTSLayerVisitorFactoryInterface
    {
        public static SelectAdvancedRTSLayerVisitorFactory instance;

        static this()
        {
            SelectAdvancedRTSLayerVisitorFactory.instance = new SelectAdvancedRTSLayerVisitorFactory();
        }
    

        public static SelectAdvancedRTSLayerVisitorFactory getInstance()
        {
        return SelectAdvancedRTSLayerVisitorFactory.instance;
        }
    

        public this()
        {
        }
    

        public virtual Visitor create(SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput)
        {
        return new SelectAdvancedRTSLayerVisitor(selectedRTSLayersPlayerGameInput);
        }
    }
}

