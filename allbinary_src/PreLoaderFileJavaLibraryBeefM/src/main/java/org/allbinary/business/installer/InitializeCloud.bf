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

    public class InitializeCloud
    {
        public LogUtil logUtil;
        public const String CLOUD = "cloud/";
        public const String CLOUD_UPDATE = "cloudupdate/";

        public void jfields_InitializeCloud()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_InitializeCloud();
        }
    

        public virtual bool initialize(String cloud, bool overwriteNewer, bool overwriteAll, int32 current, int32 total)
        {
        {
            if (AbIOSystem.getInstance().isType("com.vobject.appengine.java.io"))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_(URLGLOBALS.getWebappPath());
                stringBuffer.append_(cloud);
                stringBuffer.append_(PATH_GLOBALS.getInstance().DATA_PATH);
                AbPath path = new AbPath(JR.toString(stringBuffer), StringUtil.getInstance().EMPTY_STRING);
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_(URLGLOBALS.getWebappPath());
                AbPath realPath = new AbPath(JR.toString(stringBuffer), StringUtil.getInstance().EMPTY_STRING);
                AbFile file = AbFile.createAbFileFromAbPath(path);
                BasicArrayList fileBasicArrayList = Directory.getInstance().search(file, true);
                int32 size = fileBasicArrayList.size();
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_("Searched: ");
                stringBuffer.append_(path.toFileSystemString());
                stringBuffer.append_(" BasicArrayList: ");
                stringBuffer.appendint(size);
                int32 portion = (size / total) + 1;
                int32 start = portion * current;
                int32 end = start + portion;
                if (end > size)
                {
                    end = size;
                }
                stringBuffer.append_(" Section: ");
                stringBuffer.appendint(start);
                stringBuffer.append_(" - ");
                stringBuffer.appendint(end);
                this.logUtil.putF(JR.toString(stringBuffer), this, "initialize()");
                AbFile nextFile = null;
                for (int32 index = start; index < end; index++)
                {
                    nextFile = ((AbFile)(Object)(fileBasicArrayList.get(index)));
                    if (nextFile.isDirectory())
                    {
                    }
                    else
                    {
                        FileUtil.getInstance().copyToCloud(nextFile, path, realPath, cloud, overwriteNewer, overwriteAll);
                    }
                }
                this.logUtil.putF("Copied Files To Cloud", this, "initialize()");
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Unable to copy installer files into cloud", this, "initialize()", e);
            return false;
        }
        }
    }
}

