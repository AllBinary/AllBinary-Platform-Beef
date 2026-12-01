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

    public class Points : PointsInterface
    {
        public BasicArrayList pointVector;
    

        public this()
        {
        this.pointVector = new BasicArrayListD();
        }
    

        public virtual void init()
        {
        this.pointVector.clear();
        }
    

        public virtual BasicArrayList getPoints()
        {
        return this.pointVector;
        }
    

        public virtual void addPoints(BasicArrayList vector)
        {
        this.pointVector.addAll2(vector);
        }
    

        public virtual bool isValid()
        {
        if (this.pointVector.size() > 1)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual int32 getSize()
        {
        return this.pointVector.size();
        }
    }
}

