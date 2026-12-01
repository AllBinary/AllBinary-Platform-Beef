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

    public class BufferedWriterUtil
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public CommonLabels commonLabels;
        public String REMOVING_OLD;
        public static BufferedWriterUtil instance;

        static this()
        {
            BufferedWriterUtil.instance = new BufferedWriterUtil();
        }

        public this()
        {
            this.jfields_BufferedWriterUtil();
        }

        public void jfields_BufferedWriterUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.commonLabels = CommonLabels.getInstance();
            this.REMOVING_OLD = "Remove old for overwriting: ";
        }
    

        public static BufferedWriterUtil getInstance()
        {
        return BufferedWriterUtil.instance;
        }
    

        public virtual void overwrite(String path, String data)
        {
        AbFile abFile = AbFile.createAbFile(path);
        if (abFile.exists())
        {
            this.logUtil.putF(JR.cat(JR.str(this.REMOVING_OLD), JR.str(path)), this, this.commonStrings.CREATE);
            abFile.delete_();
        }
        else
        {
            String name = AbPathData.getInstance().removeNameFromPath(path);
            AbFile abFileDirectory = AbFile.createAbFile(name);
            if (abFileDirectory.exists())
            {
            }
            else
            {
                StringMaker stringBuilder = new StringMaker();
                this.logUtil.putF(JR.toString(stringBuilder.append_(this.commonStrings.CREATE).append_(this.commonLabels.COLON_SEP).append_(name)), this, this.commonStrings.CREATE);
                bool result = abFileDirectory.mkdirs();
                stringBuilder.delete_(0, stringBuilder.length());
                this.logUtil.putF(JR.toString(stringBuilder.append_(this.commonLabels.RESULT_).appendboolean(result)), this, this.commonStrings.CREATE);
            }
        }
        this.write(abFile, data);
        }
    

        public virtual void overwrite(AbFile abFile, String data)
        {
        if (abFile.exists())
        {
            this.logUtil.putF(JR.cat(JR.str(this.REMOVING_OLD), JR.str(abFile.getPath())), this, this.commonStrings.CREATE);
            abFile.delete_();
        }
        else
        {
            String name = AbPathData.getInstance().removeNameFromPath(abFile.getAbsolutePath());
            AbFile abFileDirectory = AbFile.createAbFile(name);
            if (abFileDirectory.exists())
            {
            }
            else
            {
                StringMaker stringBuilder = new StringMaker();
                this.logUtil.putF(JR.toString(stringBuilder.append_(this.commonStrings.CREATE).append_(this.commonLabels.COLON_SEP).append_(name)), this, this.commonStrings.CREATE);
                bool result = abFileDirectory.mkdirs();
                stringBuilder.delete_(0, stringBuilder.length());
                this.logUtil.putF(JR.toString(stringBuilder.append_(this.commonLabels.RESULT_).appendboolean(result)), this, this.commonStrings.CREATE);
            }
        }
        this.write(abFile, data);
        }
    

        public virtual void write(AbFile abFile, String data)
        {
        BufferedWriter fileOut = new BufferedWriter(new FileWriter(AbFileNativeUtil.get(abFile)));
        fileOut.write(data, 0, JString.length(data));
        fileOut.newLine();
        fileOut.flush();
        }
    }
}

