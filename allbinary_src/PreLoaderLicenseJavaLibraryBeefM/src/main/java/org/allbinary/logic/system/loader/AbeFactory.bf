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

    public class AbeFactory
    {
        public LogUtil logUtil;
        public bool useCustomLoader;
        public static AbeFactory instance;

        static this()
        {
            AbeFactory.instance = new AbeFactory();
        }

        public void jfields_AbeFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.useCustomLoader = false;
        }
    

        public static AbeFactory getInstance()
        {
        return AbeFactory.instance;
        }
    

        public this()
        {
            this.jfields_AbeFactory();
        }
    

        public virtual Object getInstance(AbeClientInformationInterface abeClientInformation, String className)
        {
        {
            return this.getClass(abeClientInformation, className).newInstance();
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR))
            {
                this.logUtil.put(JR.cat("Failure for: ", JR.str(className)), this, "getInstance(classname)", e);
            }
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR))
            {
                this.logUtil.put(JR.cat("Failure for: ", JR.str(className)), this, "getInstance(classname)", e);
            }
            return null;
        }
        }
    

        public virtual Object getInstance(AbeClientInformationInterface abeClientInformation, String className, String[] classes, Object[] params_)
        {
        Constructor constructor = null;
        {
            ClassLoader parent = WebappClassLoaderInfo.getLoader();
            if (this.useCustomLoader)
            {
                ClassLoader loader = new AbeClassLoader(parent, AbKeys.getInstance().getKey(abeClientInformation, className));
                String myClass = loader.loadClass(className);
                constructor = myClass.getConstructor(classes);
                return constructor.newInstance(params_);
            }
            else
            {
                String myClass = parent.loadClass(className);
                constructor = myClass.getConstructor(classes);
                return constructor.newInstance(params_);
            }
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Failure for: ");
                stringBuffer.append_(className);
                stringBuffer.append_(CommonSeps.getInstance().SPACE);
                stringBuffer.append_(ConstructorUtil.view(constructor, CommonSeps.getInstance().NEW_LINE));
                this.logUtil.put(JR.toString(stringBuffer), this, "getInstance(className,params)", e);
            }
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Failure for: ");
                stringBuffer.append_(className);
                stringBuffer.append_(CommonSeps.getInstance().SPACE);
                stringBuffer.append_(ConstructorUtil.view(constructor, CommonSeps.getInstance().NEW_LINE));
                this.logUtil.put(JR.toString(stringBuffer), this, "getInstance(className,params)", e);
            }
            return null;
        }
        }
    

        public virtual String getClass(AbeClientInformationInterface abeClientInformation, String className)
        {
        {
            ClassLoader parent = WebappClassLoaderInfo.getLoader();
            if (this.useCustomLoader)
            {
                ClassLoader loader = new AbeClassLoader(parent, AbKeys.getInstance().getKey(abeClientInformation, className));
                String c = loader.loadClass(className);
                return c;
            }
            else
            {
                String c = parent.loadClass(className);
                return c;
            }
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR))
            {
                this.logUtil.put(JR.cat("Failure for: ", JR.str(className)), this, "getClass(className)", e);
            }
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR))
            {
                this.logUtil.put(JR.cat("Failure for: ", JR.str(className)), this, "getClass(className)", e);
            }
            return null;
        }
        }
    }
}

