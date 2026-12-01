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

    public class IncludeFileExtensionsBooleanFileVisitor : BooleanFileVisitor
    {
    

        public this(BasicArrayList filterStringBasicArrayList) : base(filterStringBasicArrayList)
        {
        
        }
    

        public override Object visit(AbFile file)
        {
        if (this.getFilterStringBasicArrayList().size() == 0)
        {
            return false;
        }
        return base.visit(file);
        }
    

        public override Object visit(AbFile file, String fileNameString)
        {
        String fileNameAndExtension = file.getPath();
        if (JString.length(fileNameAndExtension) > JString.length(fileNameString))
        {
            int32 startIndex = JString.length(fileNameAndExtension) - JString.length(fileNameString);
            String fileName = JString.substring(fileNameAndExtension, startIndex);
            if (JString.compareTo(fileName, fileNameString) == 0)
            {
                return true;
            }
        }
        return false;
        }
    }
}

