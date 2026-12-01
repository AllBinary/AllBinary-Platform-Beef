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

    public class FileLog
    {
        public static StringUtil stringUtil;
        public const int64 logLength = 33000000;
        public const String logPath = "g:\\log\\";
        public static String extension_;
        public static String fileName;
        public static String backupFileName;
        public const String ORG_ALLBINARY = "org.allbinary: ";
        public static bool firstTime;
        public static File logFile;
        public static File logFileBak;
        public static BufferedWriter fileOut;
        public static int32 backupIndex;

        static this()
        {
            FileLog.stringUtil = StringUtil.getInstance();
            FileLog.extension_ = JString.newString("dat");
            FileLog.fileName = JString.newString(JR.cat("log.", JR.str(FileLog.extension_)));
            FileLog.backupFileName = JString.concat(FileLog.fileName, ".bak");
            FileLog.firstTime = true;
            FileLog.logFile = new File(FileLog.logPath, FileLog.fileName);
        }
    

        public this()
        {
        }
    

        public static bool createLogFile()
        {
        {
            FileLog.logFile = new File(FileLog.logPath, FileLog.fileName);
            if (!(FileLog.firstTime))
            {
                FileLog.fileOut = new BufferedWriter(new FileWriter(FileLog.logFile));
            }
            else
            {
                FileLog.firstTime = false;
                RandomAccessFile raFile = new RandomAccessFile(FileLog.logFile, "rw");
                raFile.seek(raFile.length());
                FileLog.fileOut = new BufferedWriter(new FileWriter(raFile.getFD()));
            }
            bool canWrite = FileLog.logFile.canWrite();
            return canWrite;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            JSystem.out_.println(JR.cat("Error Creating Log: ", JR.str(e)));
            return false;
        }
        }
    

        public static bool createLogFileBackup()
        {
        {
            StringMaker stringMaker = new StringMaker();
            FileLog.logFileBak = new File(FileLog.logPath, JR.toString(stringMaker.append_(FileLog.backupFileName).append_(CommonSeps.getInstance().PERIOD).appendint(FileLog.backupIndex)));
            while (FileLog.logFileBak.isFile())
            {
                FileLog.backupIndex++;
                stringMaker.delete_(0, stringMaker.length());
                FileLog.logFileBak = new File(FileLog.logPath, JR.toString(stringMaker.append_(FileLog.backupFileName).append_(CommonSeps.getInstance().PERIOD).appendint(FileLog.backupIndex)));
            }
            String line = "";
            BufferedWriter tmpOut = new BufferedWriter(new FileWriter(FileLog.logFileBak));
            BufferedReader tmpIn = new BufferedReader(new FileReader(FileLog.logFile));
            while (tmpIn.ready())
            {
                line = tmpIn.readLine();
                tmpOut.write(line, 0, JString.length(line));
                tmpOut.newLine();
            }
            tmpOut.flush();
            tmpOut.close();
            tmpIn.close();
            FileLog.logFile.delete_();
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            JSystem.out_.println(JR.cat("Error Creating Backup: ", JR.str(e)));
            return false;
        }
        }
    

        public static String put(String specialMessage, Object anyType, String functionName)
        {
        return FileLog.put(specialMessage, anyType, functionName, null);
        }
    

        public static String put(String specialMessage, Object anyType, String functionName, JThrowable exception)
        {
            var specialMessage = specialMessage;
            var functionName = functionName;
        {
            if (FileLog.firstTime == true)
            {
                FileLog.createLogFileBackup();
                if (FileLog.createLogFile() == false)
                {
                    return JString.newString("Log File Creation Error");
                }
            }
            int64 length = FileLog.logFile.length();
            if (length > FileLog.logLength)
            {
                if ((!((FileLog.createLogFileBackup()))) || (FileLog.createLogFile() == false))
                {
                    return JString.newString("Couldn't Create a Backup file");
                }
            }
            String className = JString.newString(FileLog.stringUtil.NULL_STRING);
            if (functionName == null)
            {
                functionName = JString.newString(FileLog.stringUtil.NULL_STRING);
            }
            if (specialMessage == null)
            {
                specialMessage = JString.newString(FileLog.stringUtil.NULL_STRING);
            }
            if (JR.getClass(anyType) != null)
            {
                className = JString.newString(JR.getClass(anyType));
            }
            String message = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception);
            FileLog.fileOut.write(message, 0, JString.length(message));
            FileLog.fileOut.newLine();
            FileLog.fileOut.flush();
            return JString.newString(JR.cat(JR.str(FileLog.ORG_ALLBINARY), JR.str(message)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return JString.newString(JR.cat("Error: ", JR.str(e)));
        }
        }
    

        public static String put(String specialMessage, String className, String functionName)
        {
        return FileLog.put(specialMessage, className, functionName, null);
        }
    

        public static String put(String specialMessage, String className, String functionName, JException exception)
        {
            var specialMessage = specialMessage;
            var functionName = functionName;
        {
            if (FileLog.firstTime == true)
            {
                FileLog.createLogFileBackup();
                if (FileLog.createLogFile() == false)
                {
                    return JString.newString("Log File Creation Error");
                }
            }
            int64 length = FileLog.logFile.length();
            if (length > FileLog.logLength)
            {
                if ((!((FileLog.createLogFileBackup()))) || (FileLog.createLogFile() == false))
                {
                    return JString.newString("Couldn't Create a Backup file");
                }
            }
            if (functionName == null)
            {
                functionName = JString.newString(FileLog.stringUtil.NULL_STRING);
            }
            if (specialMessage == null)
            {
                specialMessage = JString.newString(FileLog.stringUtil.NULL_STRING);
            }
            String message = LogFormatUtil.getInstance().get(className, functionName, specialMessage, exception);
            FileLog.fileOut.write(message, 0, JString.length(message));
            FileLog.fileOut.newLine();
            FileLog.fileOut.flush();
            return JString.newString(JR.cat(JR.str(FileLog.ORG_ALLBINARY), JR.str(message)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return JString.newString(JR.cat("Error: ", JR.str(e)));
        }
        }
    

        public static String getFilePath()
        {
        return JR.cat(JR.str(FileLog.logPath), JR.str(FileLog.fileName));
        }
    }
}

