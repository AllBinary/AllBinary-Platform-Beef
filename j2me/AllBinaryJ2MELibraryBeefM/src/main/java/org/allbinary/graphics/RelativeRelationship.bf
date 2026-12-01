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

    public class RelativeRelationship
    {
        public BasicArrayList typesAllowedList;
        public int32 x;
        public int32 y;
        public int32 z;
        public static RelativeRelationship NULL_RELATIVE_RELATIONSHIP;

        static this()
        {
            RelativeRelationship.NULL_RELATIVE_RELATIONSHIP = new RelativeRelationship(PointFactory.getInstance().ZERO_ZERO, BasicArrayListUtil.getInstance().getImmutableInstance());
        }
    

        public this(GPoint point, BasicArrayList typesAllowedList)
        {
        this.x = point.getX();
        this.y = point.getY();
        this.z = point.getZ();
        this.typesAllowedList = typesAllowedList;
        }
    

        public virtual int32 getX()
        {
        return this.x;
        }
    

        public virtual int32 getY()
        {
        return this.y;
        }
    

        public virtual int32 getZ()
        {
        return this.z;
        }
    

        public virtual BasicArrayList getTypesAllowedList()
        {
        return this.typesAllowedList;
        }
    

        public virtual void setTypesAllowedList(BasicArrayList typesAllowedList)
        {
        this.typesAllowedList = typesAllowedList;
        }
    }
}

