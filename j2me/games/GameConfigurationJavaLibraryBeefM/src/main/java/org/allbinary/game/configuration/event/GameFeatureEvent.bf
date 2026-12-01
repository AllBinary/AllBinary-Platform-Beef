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

    public class GameFeatureEvent : AllBinaryEventObject
    {
        public String whatChanged;
    

        public this(Object anyType, String whatChanged) : base(anyType)
        {
        
        this.whatChanged = whatChanged;
        }
    

        public virtual String getWhatChanged()
        {
        return this.whatChanged;
        }
    

        public virtual Object getGameOption()
        {
        return this.getSource();
        }
    }
}

