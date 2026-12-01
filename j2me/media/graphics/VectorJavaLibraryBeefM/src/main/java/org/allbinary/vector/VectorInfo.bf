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

    public class VectorInfo
    {
        public int32 width;
        public int32 height;
        public int32[][] points;
        public int32 totalFrames;
    

        public this(int32 width, int32 height, int32[][] points, int32 totalFrames)
        {
        this.width = width;
        this.height = height;
        this.points = points;
        this.totalFrames = totalFrames;
        }
    

        public virtual int32 getWidth()
        {
        return this.width;
        }
    

        public void setWidth(int32 width)
        {
        this.width = width;
        }
    

        public virtual int32 getHeight()
        {
        return this.height;
        }
    

        public void setHeight(int32 height)
        {
        this.height = height;
        }
    

        public virtual int32[][] getPoints()
        {
        return this.points;
        }
    

        public void setPoints(int32[][] points)
        {
        this.points = points;
        }
    

        public virtual int32 getTotalFrames()
        {
        return this.totalFrames;
        }
    

        public void setTotalFrames(int32 totalFrames)
        {
        this.totalFrames = totalFrames;
        }
    }
}

