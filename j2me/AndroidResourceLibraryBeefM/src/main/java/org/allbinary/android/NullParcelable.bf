// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class NullParcelable : Parcelable
    {
        public static NullParcelable NULL_PARCELABLE;

        static this()
        {
            NullParcelable.NULL_PARCELABLE = new NullParcelable();
        }

        public this()
        {
        }
    

        public virtual int32 describeContents()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void writeToParcel(Parcel dest, int32 flags)
        {
        }
    }
}

