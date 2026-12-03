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

    public class InitInfo
    {
        public String TESTING;
        public String MAINPATH;
        public String TESTHTMLPATH;
        public String testing;
        public AbPath mainPath;
        public AbPath testHtmlPath;
        public bool hasRead;
        public static InitInfo instance;

        static this()
        {
            InitInfo.instance = new InitInfo();
        }

        public void jfields_InitInfo()
        {
            this.TESTING = "TESTING";
            this.MAINPATH = "MAINPATH";
            this.TESTHTMLPATH = "TESTHTMLPATH";
            this.testing = null;
            this.mainPath = null;
            this.testHtmlPath = null;
            this.hasRead = false;
        }
    

        public static InitInfo getInstance()
        {
        return InitInfo.instance;
        }
    

        public this()
        {
            this.jfields_InitInfo();
        }
    

        public virtual void set()
        {
        {
            InitInfoEntity initInfoEntity = new InitInfoEntity();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER))
            {
                PreLogUtil.put("created entity", "InitInfo", "set()");
            }
            if (!(initInfoEntity.is_()))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER))
                {
                    PreLogUtil.put("adding", "InitInfo", "set()");
                }
                initInfoEntity.add();
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER))
                {
                    PreLogUtil.put("update", "InitInfo", "set()");
                }
                initInfoEntity.update();
            }
            this.hasRead = false;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                PreLogUtil.putOE("error", "InitInfo", "set()", e);
            }
        }
        }
    

        public virtual void set(HashMap hashMap)
        {
        {
            this.testing = ((String)(Object)(hashMap.get(this.TESTING)));
            this.mainPath = new AbPath(((String)(Object)(hashMap.get(this.MAINPATH))), StringUtil.getInstance().EMPTY_STRING);
            this.testHtmlPath = new AbPath(((String)(Object)(hashMap.get(this.TESTHTMLPATH))), StringUtil.getInstance().EMPTY_STRING);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                PreLogUtil.putOE("error", "InitInfo", "set()", e);
            }
        }
        }
    

        public void get()
        {
        {
            this.testing = null;
            this.mainPath = null;
            this.testHtmlPath = null;
            InitInfoEntity initInfoEntity = new InitInfoEntity();
            initInfoEntity.get();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                PreLogUtil.putOE("error", "InitInfo", "set()", e);
            }
            return;
        }
        }
    

        public virtual void setHasRead(bool value)
        {
        this.hasRead = value;
        }
    

        public void updateIfNeeded()
        {
        {
            if (!(this.hasRead))
            {
                this.hasRead = true;
                this.get();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                PreLogUtil.putOE("error", "InitInfo", "updateIfNeeded()", e);
            }
            return;
        }
        }
    

        public virtual bool isTesting()
        {
        {
            this.updateIfNeeded();
            return BooleanUtil.getInstance().getFromString(this.testing);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                PreLogUtil.putOE("error", "InitInfo", "updateIfNeeded()", e);
            }
            return false;
        }
        }
    

        public virtual String getTesting()
        {
        this.updateIfNeeded();
        return this.testing;
        }
    

        public virtual String getTestHtmlPath()
        {
        this.updateIfNeeded();
        if (this.testHtmlPath != null)
        {
            return JR.toString(this.testHtmlPath);
        }
        else
        {
            return null;
        }
        }
    

        public virtual String getMainPath()
        {
        this.updateIfNeeded();
        if (this.mainPath != null)
        {
            return JR.toString(this.mainPath);
        }
        else
        {
            return null;
        }
        }
    

        public virtual void setTesting(String value)
        {
        this.testing = value;
        }
    

        public virtual void setTestHtmlPath(AbPath value)
        {
        this.testHtmlPath = value;
        }
    

        public virtual void setMainPath(AbPath value)
        {
        this.mainPath = value;
        }
    

        public virtual bool isMainPathValid(AbPath abPath)
        {
        return true;
        }
    

        public virtual bool isTestHtmlPathValid(AbPath abPath)
        {
        return true;
        }
    

        public virtual bool isTestingValid(String testing)
        {
        return BooleanUtil.getInstance().isStringBoolean(testing);
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(this.TESTING, this.getTesting());
        hashMap.put(this.MAINPATH, this.getMainPath());
        hashMap.put(this.TESTHTMLPATH, this.getTestHtmlPath());
        return hashMap;
        }
    }
}

