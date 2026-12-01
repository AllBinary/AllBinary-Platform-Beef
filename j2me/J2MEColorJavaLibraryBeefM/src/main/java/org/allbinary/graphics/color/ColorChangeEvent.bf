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

    public class ColorChangeEvent : AllBinaryEventObject
    {
        public BasicColor basicColor;

        public void jfields_ColorChangeEvent()
        {
            this.basicColor = BasicColorFactory.getInstance().WHITE;
        }
    

        public this(Object anyType) : base(anyType)
        {
            this.jfields_ColorChangeEvent();
        
        }
    

        public virtual void setBasicColorP(BasicColor basicColor)
        {
        this.basicColor = basicColor;
        }
    

        public virtual BasicColor getBasicColorP()
        {
        return this.basicColor;
        }
    }
}

