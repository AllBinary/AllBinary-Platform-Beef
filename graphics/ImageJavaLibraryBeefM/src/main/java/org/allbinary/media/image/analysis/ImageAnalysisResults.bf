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

    public class ImageAnalysisResults
    {
        public ImageColorRangeResults imageColorRangeResults;
        public ImageColorResults imageColorResults;
        public float averageAmbientLevel;
    

        public this()
        {
        this.imageColorRangeResults = new ImageColorRangeResults();
        this.imageColorResults = new ImageColorResults();
        }
    

        public virtual ImageColorRangeResults getImageColorRangeResults()
        {
        return this.imageColorRangeResults;
        }
    

        public virtual void setImageColorRangeResults(ImageColorRangeResults imageColorRangeResults)
        {
        this.imageColorRangeResults = imageColorRangeResults;
        }
    

        public virtual float getAverageAmbientLevel()
        {
        return this.averageAmbientLevel;
        }
    

        public virtual void setAverageAmbientLevel(float averageAmbientLevel)
        {
        this.averageAmbientLevel = averageAmbientLevel;
        }
    

        public virtual ImageColorResults getImageColorResults()
        {
        return this.imageColorResults;
        }
    

        public virtual void setImageColorResults(ImageColorResults imageColorResults)
        {
        this.imageColorResults = imageColorResults;
        }
    }
}

