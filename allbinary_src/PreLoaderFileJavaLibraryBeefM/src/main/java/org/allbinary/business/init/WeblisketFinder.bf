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

    public class WeblisketFinder
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public SubDirectory subDirectory;
        public static WeblisketFinder instance;
        public const String KEY = "installerdata.dat";

        static this()
        {
            WeblisketFinder.instance = new WeblisketFinder();
        }

        public void jfields_WeblisketFinder()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.subDirectory = SubDirectory.getInstance();
        }
    

        public static WeblisketFinder getInstance()
        {
        return WeblisketFinder.instance;
        }
    

        public this()
        {
            this.jfields_WeblisketFinder();
        }
    

        public virtual BasicArrayList findAll(String path)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "findAll");
            return this.subDirectory.search(WeblisketFinder.KEY, AbFile.createAbFile(path));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "findAll", e);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "findAll", e);
            }
            return null;
        }
        }
    

        public virtual String getInstallationPath(AbFile file)
        {
        {
            String filePath = file.getPath();
            int32 end = JString.indexOf(filePath, WeblisketFinder.KEY);
            if (end < 0)
            {
                return null;
            }
            return JString.substring(filePath, 0, end);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstallationPath", e);
            }
            return null;
        }
        }
    

        public static void main(String[] args)
        {
        StringUtil stringUtil = StringUtil.getInstance();
        BasicArrayList vector = WeblisketFinder.getInstance().findAll(stringUtil.EMPTY_STRING);
        JSystem.out_.println(vector.size());
        }
    }
}

