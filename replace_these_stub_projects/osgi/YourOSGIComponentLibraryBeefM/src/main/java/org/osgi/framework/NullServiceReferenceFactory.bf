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

    public class NullServiceReferenceFactory
    {
        public NullServiceReference NULL_SERVICE_REFERENCE;
        public static NullServiceReferenceFactory instance;

        static this()
        {
            NullServiceReferenceFactory.instance = new NullServiceReferenceFactory();
        }

        public this()
        {
            this.jfields_NullServiceReferenceFactory();
        }

        public void jfields_NullServiceReferenceFactory()
        {
            this.NULL_SERVICE_REFERENCE = new NullServiceReference();
        }
    

        public static NullServiceReferenceFactory getInstance()
        {
        return NullServiceReferenceFactory.instance;
        }
    }
}

