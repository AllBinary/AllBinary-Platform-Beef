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

    public class ImageColorRangeResults
    {
        public ColorRangeInterface colorRangeInterface;
        public int64 matchingPixelsChecked;
        public int64 totalPixelsChecked;
    

        public this()
        {
        this.setColorRangeInterface(((ColorRangeInterface)(Object)(new ColorRange())));
        }
    

        public virtual ColorRangeInterface getColorRangeInterface()
        {
        return this.colorRangeInterface;
        }
    

        public virtual void setColorRangeInterface(ColorRangeInterface colorRangeInterface)
        {
        this.colorRangeInterface = colorRangeInterface;
        }
    

        public virtual int64 getMatchingPixelsChecked()
        {
        return this.matchingPixelsChecked;
        }
    

        public virtual void setMatchingPixelsChecked(int64 matchingPixelsChecked)
        {
        this.matchingPixelsChecked = matchingPixelsChecked;
        }
    

        public virtual void addMatchingPixelsChecked()
        {
        this.matchingPixelsChecked++;
        }
    

        public virtual int64 getTotalPixelsChecked()
        {
        return this.totalPixelsChecked;
        }
    

        public virtual void addTotalPixelsChecked()
        {
        this.totalPixelsChecked++;
        }
    

        public virtual void setTotalPixelsChecked(int64 totalPixelsChecked)
        {
        this.totalPixelsChecked = totalPixelsChecked;
        }
    

        public virtual float getPercent()
        {
        return ((((float)(this.getMatchingPixelsChecked()))) / this.getTotalPixelsChecked());
        }
    }
}

