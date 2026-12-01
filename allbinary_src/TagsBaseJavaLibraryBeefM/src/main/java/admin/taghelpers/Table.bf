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

    public class Table : TableInterface
    {
        public CommonStrings commonStrings;

        public this()
        {
            this.jfields_Table();
        }

        public void jfields_Table()
        {
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public virtual String drop()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual String create()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual String restore()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual String backup()
        {
        { JR.Throw(new JRuntimeException()); return default; }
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

