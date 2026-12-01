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

    public class NullXmlRpcHandler : XmlRpcHandler
    {
        public static NullXmlRpcHandler NULL_XML_RPC_HANDLER;

        static this()
        {
            NullXmlRpcHandler.NULL_XML_RPC_HANDLER = new NullXmlRpcHandler();
        }

        public this()
        {
        }
    

        public virtual Object execute(String method, BasicArrayList params_)
        {
        return NullUtil.getInstance().NULL_OBJECT;
        }
    }
}

