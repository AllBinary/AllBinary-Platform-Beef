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

    public class InputRobotFactory
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ABHashtable hashtable;
        public HelpSetListener helpSetListenerInterface;
        public static InputRobotFactory inputRobotFactory;

        static this()
        {
            InputRobotFactory.inputRobotFactory = new InputRobotFactory();
        }

        public void jfields_InputRobotFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.hashtable = StdUtil.getInstance().createHashtable();
        }
    

        public static InputRobotFactory getInstance()
        {
        return InputRobotFactory.inputRobotFactory;
        }
    

        public this()
        {
            this.jfields_InputRobotFactory();
        {
            GraphicsEnvironment graphenv = GraphicsEnvironment.getLocalGraphicsEnvironment();
            GraphicsDevice[] screens = graphenv.getScreenDevices();
            InputRobotInterface inputRobotInterface = null;
            for (int32 i = 0; i < ((int32)screens.Count); i++)
            {
                inputRobotInterface = ((InputRobotInterface)(Object)(new InputRobot(screens[i])));
                this.logUtil.putF(JR.cat("Adding Robot: ", JR.str(inputRobotInterface.getName())), this, "getRobots");
                this.get().put(inputRobotInterface.getName(), inputRobotInterface);
            }
            this.logUtil.putF(JR.cat("Number Of Robots: ", JR.str(this.hashtable.size())), this, "getRobots");
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public virtual void addListener(HelpSetListener helpSetListenerInterface)
        {
        this.helpSetListenerInterface = helpSetListenerInterface;
        }
    

        public virtual void add(InputRobotInterface inputRobotInterface)
        {
        this.logUtil.putF(JR.cat("Adding InputRobotInterface: ", JR.str(inputRobotInterface.getName())), this, "add");
        this.get().put(inputRobotInterface.getName(), inputRobotInterface);
        HelpSet helpSet = inputRobotInterface.getHelpSet();
        if (this.helpSetListenerInterface != null)
        {
            if (helpSet != null)
            {
                if (!(JavaHelpSetNotifier.isNotified(helpSet)))
                {
                    HelpSetEvent helpSetEvent = new HelpSetEvent(this, helpSet, HelpSetEvent.HELPSET_ADDED);
                    this.helpSetListenerInterface.helpSetAdded(helpSetEvent);
                }
            }
            else
            {
                this.logUtil.putF(JR.cat("Null HelpSet For: ", JR.str(inputRobotInterface.getName())), this, "add");
            }
        }
        else
        {
            this.logUtil.putF("No HelpSet Listener", this, "add");
        }
        }
    

        public virtual void loadLibraries()
        {
        Set set = this.get().keySet();
        this.logUtil.putF("Loading Libraries", this, "loadLibraries");
        Object[] nameArray = set.toArray();
        int32 size = ((int32)nameArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            InputRobotInterface inputRobotInterface = InputRobotFactory.getInstance().get(((String)(Object)(nameArray[index])));
            InputRobotFactory.loadLibrary(inputRobotInterface);
        }
        }
    

        public static void loadLibraries(Collection collection)
        {
        LogUtil logUtil = LogUtil.getInstance();
        logUtil.putF("Loading Libraries", "InputRobotFactory", "loadLibraries");
        Iterator iterator = collection.iterator();
        while (iterator.hasNext())
        {
            InputRobotFactory.loadLibrary(((InputRobotInterface)(Object)(iterator.next())));
        }
        }
    

        public static void loadLibrary(InputRobotInterface inputRobotInterface)
        {
        LogUtil logUtil = LogUtil.getInstance();
        if (InterfaceUtil.isImplemented("SecuredNativeLibraryInterface", inputRobotInterface))
        {
            logUtil.putF(JR.cat("Loading Library: ", JR.str(inputRobotInterface.getName())), "InputRobotFactory", "loadLibraries");
            SecuredNativeLibraryInterface securedNativeLibraryInterface = ((SecuredNativeLibraryInterface)(Object)(inputRobotInterface));
            securedNativeLibraryInterface.load();
        }
        }
    

        public virtual void unloadLibraries()
        {
        this.logUtil.putF("Unloading Libraries", this, "unloadLibraries");
        Set set = this.get().keySet();
        InputRobotInterface inputRobotInterface = null;
        Object[] inputRobotArray = set.toArray();
        int32 size = ((int32)inputRobotArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            inputRobotInterface = this.get(((String)(Object)(inputRobotArray[index])));
            if (InterfaceUtil.isImplemented("SecuredNativeLibraryInterface", inputRobotInterface))
            {
                this.logUtil.putF(JR.cat("Unloading Library: ", JR.str(inputRobotInterface.getName())), this, "unloadLibraries");
                SecuredNativeLibraryInterface securedNativeLibraryInterface = ((SecuredNativeLibraryInterface)(Object)(inputRobotInterface));
                securedNativeLibraryInterface.unload();
            }
        }
        }
    

        public virtual ABHashtable get()
        {
        return this.hashtable;
        }
    

        public virtual InputRobotInterface get(String name)
        {
        this.logUtil.putF(JR.cat("Getting Robot: ", JR.str(name)), this, "getRobots");
        return ((InputRobotInterface)(Object)(this.hashtable.get(name)));
        }
    }
}

