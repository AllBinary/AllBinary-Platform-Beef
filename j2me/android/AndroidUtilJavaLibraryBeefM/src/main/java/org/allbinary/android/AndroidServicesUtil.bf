// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2019 AllBinary 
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

    public class AndroidServicesUtil
    {
        public LogUtil logUtil;
        public ResourceUtil resourceUtil;
        public int32 SERVICE_LIMIT_MAX;
        public String IS_SERVICE_RUNNING;
        public String SERVICE_NOT_FOUND_RUNNING;
        public static AndroidServicesUtil instance;

        static this()
        {
            AndroidServicesUtil.instance = new AndroidServicesUtil();
        }

        public this()
        {
            this.jfields_AndroidServicesUtil();
        }

        public void jfields_AndroidServicesUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.resourceUtil = ResourceUtil.getInstance();
            this.SERVICE_LIMIT_MAX = 1000;
            this.IS_SERVICE_RUNNING = "isServiceRunning";
            this.SERVICE_NOT_FOUND_RUNNING = "Service not found Running: ";
        }
    

        public static AndroidServicesUtil getInstance()
        {
        return AndroidServicesUtil.instance;
        }
    

        public virtual bool isServiceRunning(String name)
        {
        ActivityManager activityManager = ((ActivityManager)(Object)(this.resourceUtil.getContext().getSystemService(Context.ACTIVITY_SERVICE)));
        List runningServicesList = activityManager.getRunningServices(this.SERVICE_LIMIT_MAX);
        RunningServiceInfo runningServiceInfo = null;
        ComponentName serviceComponent = null;
        String serviceName = null;
        int32 size = runningServicesList.size();
        for (int32 index = 0; index < size; index++)
        {
            runningServiceInfo = runningServicesList.get(index);
            serviceComponent = runningServiceInfo.service;
            serviceName = JR.toString(serviceComponent);
            if (JString.indexOf(serviceName, name) >= 0)
            {
                return true;
            }
        }
        this.logUtil.putF(JR.cat(JR.str(this.SERVICE_NOT_FOUND_RUNNING), JR.str(name)), this, this.IS_SERVICE_RUNNING);
        return false;
        }
    }
}

