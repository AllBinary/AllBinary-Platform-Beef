// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class GeologicalResource
    {
        public int32 total;
        public int32 initTotal;
    

        public this(int32 initTotal)
        {
        this.initTotal = initTotal;
        this.init();
        }
    

        public virtual void init()
        {
        this.setTotal(this.initTotal);
        }
    

        public virtual void add(int32 value)
        {
        int32 max = JInteger.MAX_VALUE;
        if ((this.getTotal() + value) > max)
        {
            this.setTotal(max);
        }
        else
        {
            this.setTotal(this.getTotal() + value);
        }
        }
    

        public virtual void remove(int32 value)
        {
        if ((this.getTotal() - value) < 0)
        {
            this.setTotal(0);
        }
        else
        {
            this.setTotal(this.getTotal() - value);
        }
        }
    

        public virtual int32 getTotal()
        {
        return this.total;
        }
    

        public virtual void setTotal(int32 total)
        {
        this.total = total;
        }
    }
}

