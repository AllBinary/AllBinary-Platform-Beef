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

    public class DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor : IncludeFileExtensionsBooleanFileVisitor
    {
        public TrackedStrings trackedStrings;
        public GitProcessHelper gitProcessHelper;
        public String includesString;

        public void jfields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor()
        {
            this.trackedStrings = TrackedStrings.getInstance();
            this.gitProcessHelper = GitProcessHelper.getInstance();
        }
    

        public this(BasicArrayList filterStringBasicArrayList) : base(filterStringBasicArrayList)
        {
            this.jfields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor();
        
        this.includesString = null;
        }
    

        public this(BasicArrayList filterStringBasicArrayList, String includesString) : base(filterStringBasicArrayList)
        {
            this.jfields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor();
        
        this.includesString = includesString;
        }
    

        public override Object visit(AbFile file)
        {
        if (file.isDirectory())
        {
            return true;
        }
        if ((this.includesString == null) || (JString.indexOf(file.getAbsolutePath(), this.includesString) >= 0))
        {
            return base.visit(file);
        }
        else
        {
            return false;
        }
        }
    

        public override Object visit(AbFile file, String fileNameString)
        {
        String filePath = file.getPath();
        if (base.visit(file, fileNameString))
        {
            if (!(((JString.contains(filePath, this.trackedStrings.APPLICATION) || JString.contains(filePath, this.trackedStrings.APP)) || JString.contains(filePath, this.trackedStrings.HTML_TEMP))))
            {
                if (!((JString.contains(filePath, this.trackedStrings.TARGET_PATH_WINDOWS) || JString.contains(filePath, this.trackedStrings.TARGET_PATH_UNIX))))
                {
                    if (this.gitProcessHelper.isTracked(file))
                    {
                        return true;
                    }
                    else
                    {
                    }
                }
                else
                {
                }
            }
            else
            {
            }
        }
        return false;
        }
    

        public static void main(String[] args)
        {
        CommonDataFileStrings commonFileStrings = CommonDataFileStrings.getInstance();
        BasicArrayList list = new BasicArrayListD();
        list.add(commonFileStrings.JAVA);
        String filePath = "G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java";
        bool result = new DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(list).visit(AbFile.createAbFileFromRawPath(filePath));
        JSystem.out_.println(JR.cat(JR.cat(JR.str(filePath), " is Tracked: "), JR.str(result)));
        }
    }
}

