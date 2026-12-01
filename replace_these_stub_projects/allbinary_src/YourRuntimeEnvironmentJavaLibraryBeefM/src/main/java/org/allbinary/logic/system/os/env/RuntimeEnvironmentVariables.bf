// Generated Code Do Not Modify
namespace AllBinary
{

    public class RuntimeEnvironmentVariables
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;

        public void jfields_RuntimeEnvironmentVariables()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_RuntimeEnvironmentVariables();
        }
    

        public virtual String getTest1()
        {
        return JSystem.getProperty("java.java.home");
        }
    

        public virtual String getVariable(String var_)
        {
        Properties environmentVariables = this.get();
        return environmentVariables.getProperty(var_);
        }
    

        public virtual Properties get()
        {
        {
            Process process = null;
            Properties environmentVariables = new Properties();
            GenericOperatingSystem operatingSystemInterface = OperatingSystemFactory.getInstance().getOperatingSystemInstance();
            String osName = operatingSystemInterface.getName();
            String linuxCommand = "env";
            String windowsCommand = "cmd.exe /c set";
            String solarisCommand = linuxCommand;
            OperatingSystems operatingSystems = OperatingSystems.getInstance();
            if (JString.compareTo(osName, operatingSystems.LINUX) == 0)
            {
                process = Runtime.getRuntime().exec(linuxCommand);
            }
            else if (JString.indexOf(osName, operatingSystems.WINDOWS) >= 0)
            {
                process = Runtime.getRuntime().exec(windowsCommand);
            }
            else if (JString.compareTo(osName, operatingSystems.SOLARIS) == 0)
            {
                process = Runtime.getRuntime().exec(solarisCommand);
            }
            else
            {
                { JR.Throw(new JException()); return default; }
            }
            InputStreamReader processInputStreamReader = new InputStreamReader(process.getInputStream());
            BufferedReader bufferedReader = new BufferedReader(processInputStreamReader);
            String keyValuePair = null;
            while (((keyValuePair = bufferedReader.readLine())) != null)
            {
                int32 index = JString.indexOf(keyValuePair, ((char16)'='));
                String key = JString.substring(keyValuePair, 0, index);
                String value = JString.substring(keyValuePair, index + 1);
                environmentVariables.put(key, value);
            }
            return environmentVariables;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "get()", e);
            }
            return null;
        }
        }
    

        public virtual String getTempDir()
        {
        {
            return JSystem.getProperty("java.io.tmpdir");
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getTempDir()", e);
            }
            return null;
        }
        }
    

        public virtual String getLibraryPath()
        {
        {
            return JSystem.getProperty("java.library.path");
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getLibraryPath()", e);
            }
            return null;
        }
        }
    

        public virtual String getClassPath()
        {
        {
            return JSystem.getProperty("java.class.path");
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getClassPath()", e);
            }
            return null;
        }
        }
    

        public virtual void updateLibraryPath(String libPath)
        {
        {
            String existingPath = this.getLibraryPath();
            JSystem.setProperty("java.library.path", JR.cat(JR.cat(JR.str(libPath), ":"), JR.str(existingPath)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "updateLibraryPath()", e);
            }
        }
        }
    

        public virtual String getUserHome()
        {
        {
            return JSystem.getProperty("user.home");
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getUserHome()", e);
            }
            return null;
        }
        }
    

        public virtual String getUserDir()
        {
        {
            return JSystem.getProperty("user.dir");
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getUserDir()", e);
            }
            return null;
        }
        }
    

        public virtual void set()
        {
        {
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "get()", e);
            }
        }
        }
    

        public virtual void setVariable(String var_, String val)
        {
        {
            Process process = null;
            GenericOperatingSystem operatingSystemInterface = OperatingSystemFactory.getInstance().getOperatingSystemInstance();
            OperatingSystems operatingSystems = OperatingSystems.getInstance();
            String osName = operatingSystemInterface.getName();
            String windowsCommand = JR.cat(JR.cat(JR.cat("cmd.exe /c set", JR.str(var_)), "="), JR.str(val));
            if (JString.compareTo(osName, operatingSystems.LINUX) == 0)
            {
                { JR.Throw(new JException()); return; }
            }
            else if (JString.indexOf(osName, operatingSystems.WINDOWS) >= 0)
            {
                process = Runtime.getRuntime().exec(windowsCommand);
            }
            else if (JString.compareTo(osName, operatingSystems.SOLARIS) == 0)
            {
                { JR.Throw(new JException()); return; }
            }
            else
            {
                { JR.Throw(new JException()); return; }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().OSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setVariable()", e);
            }
        }
        }
    }
}

