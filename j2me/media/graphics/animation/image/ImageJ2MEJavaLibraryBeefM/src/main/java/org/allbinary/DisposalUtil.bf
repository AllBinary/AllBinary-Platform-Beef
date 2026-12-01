// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class DisposalUtil
    {
        public static DisposalUtil instance;

        static this()
        {
            DisposalUtil.instance = new DisposalUtil();
        }

        public this()
        {
        }
    

        public static DisposalUtil getInstance()
        {
        return DisposalUtil.instance;
        }
    

        public virtual void disposeImage(Image image)
        {
        }
    

        public virtual void disposeResource(Resource resource)
        {
        if (!(resource.isDisposed()))
        {
            resource.dispose();
        }
        }
    }
}

