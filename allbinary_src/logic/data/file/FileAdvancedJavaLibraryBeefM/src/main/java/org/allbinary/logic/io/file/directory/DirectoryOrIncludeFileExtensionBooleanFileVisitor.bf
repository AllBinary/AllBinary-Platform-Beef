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

    public class DirectoryOrIncludeFileExtensionBooleanFileVisitor : IncludeFileExtensionsBooleanFileVisitor
    {
        public String includesString;
    

        public this(BasicArrayList filterStringBasicArrayList) : base(filterStringBasicArrayList)
        {
        
        this.includesString = null;
        }
    

        public this(BasicArrayList filterStringBasicArrayList, String includesString) : base(filterStringBasicArrayList)
        {
        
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
    }
}

