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

    public class ImageComparisonSearchResultsEvent : AllBinaryEventObject
    {
        public ImageComparisonSearch imageComparisonSearch;
    

        public this(Object anyType, ImageComparisonSearch imageComparisonSearch) : base(anyType)
        {
        
        this.setImageComparisonSearch(imageComparisonSearch);
        }
    

        public virtual ImageComparisonSearch getImageComparisonSearch()
        {
        return this.imageComparisonSearch;
        }
    

        public void setImageComparisonSearch(ImageComparisonSearch imageComparisonSearch)
        {
        this.imageComparisonSearch = imageComparisonSearch;
        }
    }
}

