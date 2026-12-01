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

    public class TransformInfoHttpStoreFactory : TransformInfoFactoryInterface
    {
        public static TransformInfoHttpStoreFactory instance;

        static this()
        {
            TransformInfoHttpStoreFactory.instance = new TransformInfoHttpStoreFactory();
        }
    

        public static TransformInfoHttpStoreFactory getInstance()
        {
        return TransformInfoHttpStoreFactory.instance;
        }
    

        public this()
        {
        }
    

        public virtual TransformInfoInterface getInstance(HashMap databaseHashMap, HashMap propertiesHashMap, PageContext pageContext)
        {
        return new TransformInfoHttpStore(databaseHashMap, propertiesHashMap, pageContext);
        }
    }
}

