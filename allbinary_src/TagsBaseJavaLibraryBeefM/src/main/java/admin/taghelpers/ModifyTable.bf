// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class ModifyTable : ModifyTableInterface
    {
        public CommonStrings commonStrings;
        public TagStrings tagStrings;

        public this()
        {
            this.jfields_ModifyTable();
        }

        public void jfields_ModifyTable()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.tagStrings = TagStrings.getInstance();
        }
    

        public virtual String insert()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual String delete_()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual String update()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

