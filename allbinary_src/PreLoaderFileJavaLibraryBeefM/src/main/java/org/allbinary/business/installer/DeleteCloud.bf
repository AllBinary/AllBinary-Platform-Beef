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

    public class DeleteCloud
    {
        public LogUtil logUtil;

        public void jfields_DeleteCloud()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_DeleteCloud();
        }
    

        public virtual bool delete_(String prePath, int32 current, int32 total)
        {
        {
            if (AbIOSystem.getInstance().isType("com.vobject.appengine.java.io"))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_(URLGLOBALS.getWebappPath());
                stringBuffer.append_(prePath);
                AbPath path = new AbPath(JR.toString(stringBuffer), StringUtil.getInstance().EMPTY_STRING);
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
                    {
                        if (JString.indexOf(nextFile.getPath(), FileUploadData.getInstance().FILE) < 0)
                        {
                            nextFile.delete_();
                        }
                    }
                    if (JR.jcatching)
                    {
                        JException e = (JException)(JR.jcaught);
                    }
                }
                this.logUtil.putF("Deleted Files From Cloud", this, "initialize()");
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

