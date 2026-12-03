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

    public class AbeClassLoader : ClassLoader
    {
        public LogUtil logUtil;
        public AbCryptUtil abCryptUtil;
        public String LOAD_CLASS;
        public String ENCRYPTED_EXTENSION;
        public String key;
        public static Map classes;
        public static String PATH;

        static this()
        {
            AbeClassLoader.classes = StdUtil.getInstance().createHashMap();
        }

        public void jfields_AbeClassLoader()
        {
            this.logUtil = LogUtil.getInstance();
            this.abCryptUtil = AbCryptUtil.getInstance();
            this.LOAD_CLASS = "loadClass";
            this.ENCRYPTED_EXTENSION = JR.cat(JR.str(AbPathData.getInstance().EXTENSION_SEP), "abc");
        }
    

        public this(ClassLoader parent, String key) : base(parent)
        {
            this.jfields_AbeClassLoader();
        
        this.key = key;
        AbeClassLoader.PATH = JR.cat(JR.str(URLGLOBALS.getWebappPath()), "WEB-INF/classes/");
        }
    

        public virtual String findLoadedClass1(String name)
        {
        return ((String)(Object)(AbeClassLoader.classes.get(name)));
        }
    

        public virtual String loadClass(String name)
        {
        return this.loadClass(name, false);
        }
    

        public virtual String loadClass(String name, bool resolve)
        {
        String loadedWith = "findLoadedClass1";
        LogBuffer logBuffer = new LogBuffer();
        {
            String myClass = this.findLoadedClass1(name);
            if (myClass == null)
            {
                {
                    loadedWith = "super.loadClass";
                    String normalClass = base.loadClass(name, resolve);
                    if (normalClass != null)
                    {
                        return normalClass;
                    }
                }
                if (JR.jcatching)
                {
                    JClassNotFoundException e = (JClassNotFoundException)(JR.jcaught);
                    logBuffer.add(LogFactory.getInstance(JR.cat(JR.cat(JR.cat("Failed to Load Class: ", JR.str(name)), "\nwith: "), JR.str(loadedWith)), this, this.LOAD_CLASS, e));
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    logBuffer.add(LogFactory.getInstance(JR.cat(JR.cat(JR.cat("Failed to Load Class: ", JR.str(name)), "\nwith: "), JR.str(loadedWith)), this, this.LOAD_CLASS, e));
                }
                if (JR.jcatching)
                {
                    NoClassDefFoundError e = (NoClassDefFoundError)(JR.jcaught);
                    logBuffer.add(LogFactory.getInstanceF(JR.cat(JR.cat(JR.cat("NoClassDefFoundError Failed Loaded Class: ", JR.str(name)), "\nwith: "), JR.str(loadedWith)), this, this.LOAD_CLASS));
                }
                int8[] classBytes = this.loadClassBytesFromFile(name);
                if (classBytes == null)
                {
                    { JR.Throw(new JClassNotFoundException(JR.cat(JR.cat(JR.cat("My Bytes not loaded for: ", JR.str(name)), "\nwith: "), "loadClassBytes"))); return default; }
                }
                myClass = this.defineClass(name, classBytes, 0, ((int32)classBytes.Count));
                if (myClass == null)
                {
                    { JR.Throw(new JClassNotFoundException(JR.cat(JR.cat(JR.cat("My Class Not Defineable for: ", JR.str(name)), "\nwith: "), "loadClassBytes"))); return default; }
                }
                AbeClassLoader.classes.put(name, myClass);
            }
            else
            {
                logBuffer.add(LogFactory.getInstanceF(JR.cat(JR.cat(JR.cat("Already Loaded: ", JR.str(name)), "\nwith: "), JR.str(loadedWith)), this, this.LOAD_CLASS));
            }
            this.resolveClass(myClass);
            return myClass;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR))
            {
                logBuffer.logAll();
                this.logUtil.put(JR.cat(JR.cat(JR.cat("Failure loading: ", JR.str(name)), "\nwith: "), JR.str(loadedWith)), this, this.LOAD_CLASS, e);
            }
            return null;
        }
        }
    

        public int8[] loadClassBytesFromFile(String name)
        {
        FileInputStream in_ = null;
        String cname = StringUtil.getInstance().EMPTY_STRING;
        {
            cname = JR.cat(JR.cat(JR.str(AbeClassLoader.PATH), JR.str(JString.replace(name, ((char16)'.'), AbPathData.getInstance().SEPARATORCHAR))), JR.str(this.ENCRYPTED_EXTENSION));
            in_ = new FileInputStream(cname);
            int8[] decrypted = this.abCryptUtil.decrypt(in_, this.key);
            return decrypted;
        }
        if (JR.jcatching)
        {
            JIOException e = (JIOException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR))
            {
                this.logUtil.put(JR.cat(JR.cat(JR.cat("(Before LogBuffer Output) Failure loading Encrypted: ", JR.str(name)), " File: "), JR.str(cname)), "AbeClassLoader", "loadClassBytes", e);
            }
            StreamUtil.getInstance().close(in_);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String loadedWith = "loadClassBytes";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR))
            {
                this.logUtil.put(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat("(Before LogBuffer Output) Failed to Loaded Class: ", JR.str(name)), " File: "), JR.str(cname)), "\nwith: "), JR.str(loadedWith)), this, "loadClassBytes", e);
            }
        }
        if (JR.jcatching)
        {
            NoClassDefFoundError e = (NoClassDefFoundError)(JR.jcaught);
            String loadedWith = "loadClassBytes";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR))
            {
                this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat("(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: ", JR.str(name)), " File: "), JR.str(cname)), "\nwith: "), JR.str(loadedWith)), this, "loadClassBytes");
            }
        }
        return null;
        }
    

        public virtual String oldLoadClass(String name, bool resolve)
        {
        String loadedWith = "findLoadedClass1";
        {
            String myClass = this.findLoadedClass1(name);
            if (myClass == null)
            {
                {
                    loadedWith = "super.loadClass";
                    String normalClass = base.loadClass(name, resolve);
                    if (normalClass != null)
                    {
                        return normalClass;
                    }
                }
                if (JR.jcatching)
                {
                    JClassNotFoundException e = (JClassNotFoundException)(JR.jcaught);
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADER))
                    {
                        this.logUtil.putF(JR.cat(JR.cat(JR.cat("Failed Loaded Class: ", JR.str(name)), " with: "), JR.str(loadedWith)), this, this.LOAD_CLASS);
                    }
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADER))
                    {
                        this.logUtil.putF(JR.cat(JR.cat(JR.cat("Failed Loaded Class: ", JR.str(name)), " with: "), JR.str(loadedWith)), this, this.LOAD_CLASS);
                    }
                }
                if (JR.jcatching)
                {
                    NoClassDefFoundError e = (NoClassDefFoundError)(JR.jcaught);
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADER))
                    {
                        this.logUtil.putF(JR.cat(JR.cat(JR.cat("Failed Loaded Class: ", JR.str(name)), " with: "), JR.str(loadedWith)), this, this.LOAD_CLASS);
                    }
                }
                loadedWith = "loadClassBytes";
                int8[] classBytes = this.loadClassBytesFromFile(name);
                if (classBytes == null)
                {
                    { JR.Throw(new JClassNotFoundException(JR.cat("Bytes not loaded for: ", JR.str(name)))); return default; }
                }
                myClass = this.defineClass(name, classBytes, 0, ((int32)classBytes.Count));
                if (myClass == null)
                {
                    { JR.Throw(new JClassNotFoundException(JR.cat("Class Not Defineable for: ", JR.str(name)))); return default; }
                }
                AbeClassLoader.classes.put(name, myClass);
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADER))
                {
                    this.logUtil.putF(JR.cat(JR.cat(JR.cat("Already Loaded: ", JR.str(name)), " with: "), JR.str(loadedWith)), this, this.LOAD_CLASS);
                }
            }
            this.resolveClass(myClass);
            return myClass;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LOADERERROR))
            {
                this.logUtil.put(JR.cat("Failure loading: ", JR.str(name)), "AbeClassLoader", this.LOAD_CLASS, e);
            }
            return null;
        }
        }
    }
}

