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

    public class StoreAppClientInformation : AbeClientInformation, LongArrayIdentifierInterface
    {
        public int64[] longArrayIdentifier;
    

        public this(String name, String version, String specialName, String shortName, int64[] longArrayIdentifier) : base(name, version, specialName, shortName)
        {
        
        this.longArrayIdentifier = longArrayIdentifier;
        }
    

        public virtual int64[] getLongArrayIdentifier()
        {
        return this.longArrayIdentifier;
        }
    }
}

