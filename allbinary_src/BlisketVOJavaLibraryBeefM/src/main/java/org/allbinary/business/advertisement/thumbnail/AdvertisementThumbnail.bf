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

    public class AdvertisementThumbnail : AdvertisementThumbnailInterface
    {
        public String imageFileName;
        public String imageUrl;
        public TwoDimensionalConstraintInterface constraint;
    

        public this()
        {
        }
    

        public virtual String getFileName()
        {
        return this.imageFileName;
        }
    

        public virtual String getUrl()
        {
        return this.imageUrl;
        }
    

        public virtual TwoDimensionalConstraintInterface getTwoDimensionalConstraint()
        {
        return this.constraint;
        }
    }
}

