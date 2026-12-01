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

    public class ImageComparisonResultsEvent : AllBinaryEventObject
    {
        public ImageComparisonResult imageComparisonResult;
    

        public this(Object anyType, ImageComparisonResult imageComparisonInfo) : base(anyType)
        {
        
        this.setImageComparisonResult(imageComparisonInfo);
        }
    

        public virtual ImageComparisonResult getImageComparisonResult()
        {
        return this.imageComparisonResult;
        }
    

        public virtual void setImageComparisonResult(ImageComparisonResult imageComparisonResult)
        {
        this.imageComparisonResult = imageComparisonResult;
        }
    }
}

