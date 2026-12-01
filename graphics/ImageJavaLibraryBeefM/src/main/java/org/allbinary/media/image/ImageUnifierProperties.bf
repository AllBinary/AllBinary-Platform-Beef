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

    public class ImageUnifierProperties
    {
        public Object rows;
        public Object columns;
        public ImageUnifierCell imageUnifierCell;
    

        public this()
        {
        }
    

        public virtual int32 getWidth()
        {
        return JR.intValue(this.getColumns()) * this.getImageUnifierCell().getWidth().intValue();
        }
    

        public virtual int32 getHeight()
        {
        return JR.intValue(this.getRows()) * this.getImageUnifierCell().getHeight().intValue();
        }
    

        public virtual Object getRows()
        {
        return this.rows;
        }
    

        public virtual void setRows(Object rows)
        {
        this.rows = rows;
        }
    

        public virtual Object getColumns()
        {
        return this.columns;
        }
    

        public virtual void setColumns(Object columns)
        {
        this.columns = columns;
        }
    

        public virtual ImageUnifierCell getImageUnifierCell()
        {
        return this.imageUnifierCell;
        }
    

        public virtual void setImageUnifierCell(ImageUnifierCell imageUnifierCell)
        {
        this.imageUnifierCell = imageUnifierCell;
        }
    }
}

