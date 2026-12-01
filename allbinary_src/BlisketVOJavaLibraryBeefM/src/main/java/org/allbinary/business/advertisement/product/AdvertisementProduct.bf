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

    public class AdvertisementProduct : AdvertisementProductInterface
    {
        public String type;
        public String link;
        public int32 number;
        public TwoDimensionalConstraintInterface constraint;
    

        public this()
        {
        }
    

        public virtual String getType()
        {
        return this.type;
        }
    

        public virtual String getLink()
        {
        return this.link;
        }
    

        public virtual int32 getNumber()
        {
        return this.number;
        }
    

        public virtual TwoDimensionalConstraintInterface getTwoDimensionalConstraint()
        {
        return this.constraint;
        }
    }
}

