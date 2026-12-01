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

    public class InterfaceCastProxy : InvocationHandler
    {
        public Object anyType;
    

        public this(Object anyType)
        {
        this.anyType = anyType;
        }
    

        public static Object newInstance(Object anyType)
        {
        return Proxy.newProxyInstance(ClassLoader.getSystemClassLoader(), JR.getClass(anyType).getInterfaces(), new InterfaceCastProxy(anyType));
        }
    

        public virtual Object invoke(Object proxyObject, Method proxyMethod, Object[] proxyArgs)
        {
        String methodName = proxyMethod.getName();
        Method realMethod = JR.getClass(this.anyType).getMethod(methodName, proxyMethod.getParameterTypes());
        if (!(realMethod.isAccessible()))
        {
            realMethod.setAccessible(true);
        }
        return proxyMethod.invoke(this.anyType, proxyArgs);
        }
    }
}

