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

    public class InputAutomationNewBundleRunnable : RunnableInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public InputAutomationBundleActivator inputAutomationBundleActivator;
        public bool running;
        public BasicArrayList fileBasicArrayList;
        public const String FILE = "file:";
        public const String JAR_DIR_PROP = "org.knopflerfish.gosg.jars";
        public const String INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH = "ia/auto";
        public const int32 MODULES_START_LEVEL = 8;

        public void jfields_InputAutomationNewBundleRunnable()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(InputAutomationBundleActivator inputAutomationBundleActivator)
        {
            this.jfields_InputAutomationNewBundleRunnable();
        this.inputAutomationBundleActivator = inputAutomationBundleActivator;
        this.fileBasicArrayList = new BasicArrayListD();
        }
    

        public virtual void setThread(Thread thread)
        {
        }
    

        public virtual bool isRunning()
        {
        return this.running;
        }
    

        public virtual void setRunning(bool running)
        {
        this.running = running;
        }
    

        public void updateModules()
        {
        this.logUtil.putF(this.commonStrings.START, this, "updateModules");
        BasicArrayList list = this.findNewModules();
        int32 size = list.size();
        Bundle bundle = null;
        for (int32 index = 0; index < size; index++)
        {
            bundle = this.install(((URL)(Object)(list.get(index))));
            if (bundle != null)
            {
                bundle.start(InputAutomationNewBundleRunnable.MODULES_START_LEVEL);
            }
        }
        }
    

        public HashMap getAllJarSymbolicNameHashMap()
        {
        this.logUtil.putF(this.commonStrings.START, this, "getAllJarSymbolicNameHashMap");
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        BasicArrayList jarFileBasicArrayList = this.getJarModuleFileBasicArrayList();
        this.logUtil.putF(JR.cat("Jar Module Files: ", JR.str(jarFileBasicArrayList)), this, "getAllJarSymbolicNameHashMap");
        int32 size = jarFileBasicArrayList.size();
        File file = null;
        for (int32 index = 0; index < size; index++)
        {
            file = ((File)(Object)(jarFileBasicArrayList.get(index)));
            if (!(file.isDirectory()))
            {
                FileInputStream fileInputStream = new FileInputStream(file);
                JarInputStream jarInputStream = new JarInputStream(fileInputStream);
                Manifest manifest = jarInputStream.getManifest();
                if (manifest == null)
                {
                }
                else
                {
                    String symbolicName = manifest.getMainAttributes().getValue(Constants.JStatic.BUNDLE_SYMBOLICNAME);
                    if (symbolicName != null)
                    {
                        hashMap.put(symbolicName, new URL(JR.cat(JR.str(InputAutomationNewBundleRunnable.FILE), JR.str(file.getAbsolutePath()))));
                    }
                }
            }
        }
        return hashMap;
        }
    

        public BasicArrayList getJarModuleFileBasicArrayList()
        {
        this.logUtil.putF(this.commonStrings.START, this, "getJarModuleFileBasicArrayList");
        String baseJarPath = JSystem.getProperty(InputAutomationNewBundleRunnable.JAR_DIR_PROP);
        if (JString.startsWith(baseJarPath, InputAutomationNewBundleRunnable.FILE))
        {
            baseJarPath = JString.substring(baseJarPath, JString.length(InputAutomationNewBundleRunnable.FILE));
        }
        FileFilter jarFileFilter = BasicFileFilterUtil.getInstance(".jar");
        String path = JR.cat(JR.str(baseJarPath), JR.str(InputAutomationNewBundleRunnable.INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH));
        this.logUtil.putF(JR.cat("Path: ", JR.str(path)), this, "getJarModuleFileBasicArrayList");
        File file = new File(path);
        this.logUtil.putF(JR.cat(JR.cat(JR.cat("File: ", JR.str(file.getAbsolutePath())), " isDirectory: "), JR.str(file.isDirectory())), this, "getJarModuleFileBasicArrayList");
        return SubDirectory.getInstance().search(jarFileFilter, FileWrapperUtil.wrapFile(file));
        }
    

        public BasicArrayList getInstalledJarSymbolicNameBasicArrayList()
        {
        this.logUtil.putF(this.commonStrings.START, this, "getInstalledJarSymbolicNameBasicArrayList");
        BasicArrayList vector = new BasicArrayListD();
        BundleContext bundleContext = InputAutomationBundleActivator.getBundleContext();
        Bundle[] bundleArray = bundleContext.getBundles();
        if (bundleArray != null)
        {
            this.logUtil.putF(JR.cat("bundleArray: ", JR.str(((int32)bundleArray.Count))), this, "getInputAutomationModuleServices");
            for (int32 index = 0; index < ((int32)bundleArray.Count); index++)
            {
                Bundle bundle = bundleArray[index];
                vector.add(bundle.getSymbolicName());
            }
        }
        return vector;
        }
    

        public bool isInstalled(String symbolicName)
        {
        this.logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().START), JR.str(symbolicName)), this, "isInstalled");
        BasicArrayList list = this.getInstalledJarSymbolicNameBasicArrayList();
        int32 size = list.size();
        String nextSymbolicName = null;
        for (int32 index = 0; index < size; index++)
        {
            nextSymbolicName = ((String)(Object)(list.get(index)));
            if (JString.compareTo(nextSymbolicName, symbolicName) == 0)
            {
                return true;
            }
        }
        return false;
        }
    

        public BasicArrayList findNewModules()
        {
        this.logUtil.putF(this.commonStrings.START, this, "findNewModules");
        BasicArrayList vector = new BasicArrayListD();
        HashMap hashMap = this.getAllJarSymbolicNameHashMap();
        this.logUtil.putF(JR.cat("All: ", JR.str(hashMap)), this, "findNewModules");
        Set set = hashMap.keySet();
        Object[] symbolicNameArray = set.toArray();
        int32 size = ((int32)symbolicNameArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            String symbolicName = ((String)(Object)(symbolicNameArray[index]));
            if (!(this.isInstalled(symbolicName)))
            {
                vector.add(hashMap.get(symbolicName));
            }
        }
        return vector;
        }
    

        public Bundle install(URL url)
        {
        this.logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().START), JR.str(url)), this, "install");
        BundleContext bundleContext = InputAutomationBundleActivator.getBundleContext();
        return bundleContext.installBundle(JR.toString(url));
        }
    

        public virtual void run()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning(true);
            TimeDelayHelper timeHelper = new TimeDelayHelper(1000);
            while (this.isRunning())
            {
                timeHelper.setStartTimeTNT();
                this.logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().ELAPSED), JR.str(timeHelper.getElapsedTNT())), this, this.commonStrings.RUN);
                this.updateModules();
                break;
            }
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.RUN);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
        }
    }
}

