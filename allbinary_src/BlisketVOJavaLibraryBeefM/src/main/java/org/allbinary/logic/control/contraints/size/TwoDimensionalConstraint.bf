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

    public class TwoDimensionalConstraint : TwoDimensionalConstraintInterface
    {
        public SizeConstraintInterface widthSizeConstraintInterface;
        public SizeConstraintInterface heightSizeConstraintInterface;
    

        public this(Node node)
        {
        }
    

        public virtual SizeConstraintInterface getHeight()
        {
        return this.heightSizeConstraintInterface;
        }
    

        public virtual SizeConstraintInterface getWidth()
        {
        return this.widthSizeConstraintInterface;
        }
    

        public virtual void setHeight(SizeConstraintInterface heightSizeConstraintInterface)
        {
        this.heightSizeConstraintInterface = heightSizeConstraintInterface;
        }
    

        public virtual void setWidth(SizeConstraintInterface widthSizeConstraintInterface)
        {
        this.widthSizeConstraintInterface = widthSizeConstraintInterface;
        }
    }
}

