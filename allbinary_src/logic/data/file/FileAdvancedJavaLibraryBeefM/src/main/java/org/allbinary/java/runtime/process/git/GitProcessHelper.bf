// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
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

    public class GitProcessHelper
    {
        public TrackedStrings trackedStrings;
        public static GitProcessHelper instance;

        static this()
        {
            GitProcessHelper.instance = new GitProcessHelper();
        }

        public void jfields_GitProcessHelper()
        {
            this.trackedStrings = TrackedStrings.getInstance();
        }
    

        public static GitProcessHelper getInstance()
        {
        return GitProcessHelper.instance;
        }
    

        public this()
        {
            this.jfields_GitProcessHelper();
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        String THIS_IS_SLOW = "This is slow consider path exclusion instead";
        logUtil.putF(THIS_IS_SLOW, this, commonStrings.CONSTRUCTOR);
        }
    

        public virtual List trackedFiles(String rootAsString, String pathspec)
        {
        return this.trackedFiles(rootAsString, pathspec, ".java");
        }
    

        public virtual List trackedFiles(String rootAsString, String pathspec, String suffix)
        {
        Process process = new ProcessBuilder(this.trackedStrings.GIT_COMMAND, this.trackedStrings.CHANGE_DIRECTORY_OPTION, rootAsString, this.trackedStrings.LIST_FILES_COMMAND, this.trackedStrings.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, this.trackedStrings.PATHSPEC_SEPARATOR, pathspec).redirectError(ProcessBuilder.Redirect.INHERIT).start();
        int8[] output = process.getInputStream().readAllBytes();
        int32 exitCode = process.waitFor();
        if (exitCode != 0)
        {
            { JR.Throw(new JIllegalStateException(JR.toString(new StringMaker().append_("git ls-files failed for ").append_(rootAsString).append_(" with exit code ").appendint(exitCode)))); return default; }
        }
        List files = new ArrayList();
        int32 start = 0;
        String relativePath = null;
        for (int32 index = 0; index < ((int32)output.Count); index++)
        {
            if (output[index] == 0)
            {
                relativePath = JString.newString(output, start, index - start, StandardCharsets.UTF_8);
                if (JString.endsWith(relativePath, suffix))
                {
                    files.add(relativePath);
                }
                start = index + 1;
            }
        }
        return files;
        }
    

        public virtual bool isTracked(AbFile file)
        {
        {
            File nativeFile = AbFileNativeUtil.get(file);
            File parentFile = nativeFile.getParentFile();
            Process process = new ProcessBuilder(this.trackedStrings.GIT_COMMAND, this.trackedStrings.CHANGE_DIRECTORY_OPTION, parentFile.getPath(), this.trackedStrings.LIST_FILES_COMMAND, this.trackedStrings.ERROR_UNMATCH_OPTION, this.trackedStrings.PATHSPEC_SEPARATOR, nativeFile.getName()).redirectErrorStream(true).start();
            process.getInputStream().readAllBytes();
            return process.waitFor() == 0;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return false;
        }
        }
    }
}

