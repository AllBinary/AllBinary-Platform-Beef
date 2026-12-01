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

    public class InputMappingEvent : AllBinaryEventObject
    {
        public InputToGameKeyMapping inputToGameKeyMapping;

        public void jfields_InputMappingEvent()
        {
            this.inputToGameKeyMapping = InputToGameKeyMapping.getNullInstance();
        }
    

        public this(Object anyType) : base(anyType)
        {
            this.jfields_InputMappingEvent();
        
        }
    

        public virtual void setInputToGameKeyMapping(InputToGameKeyMapping inputToGameKeyMapping)
        {
        this.inputToGameKeyMapping = inputToGameKeyMapping;
        }
    

        public virtual InputToGameKeyMapping getInputToGameKeyMapping()
        {
        return this.inputToGameKeyMapping;
        }
    }
}

