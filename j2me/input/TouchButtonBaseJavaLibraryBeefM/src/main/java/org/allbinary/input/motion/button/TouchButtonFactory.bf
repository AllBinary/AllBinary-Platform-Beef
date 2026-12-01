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

    public class TouchButtonFactory
    {
        public BasicArrayList LIST;
        public BasicArrayList list;
        public BasicArrayList savedList;
        public bool saved;
        public static TouchButtonFactory SINGLETON;

        static this()
        {
            TouchButtonFactory.SINGLETON = new TouchButtonFactory();
        }

        public void jfields_TouchButtonFactory()
        {
            this.LIST = BasicArrayListUtil.getInstance().getImmutableInstance();
            this.list = this.LIST;
            this.savedList = this.LIST;
            this.saved = false;
        }
    

        public static TouchButtonFactory getInstance()
        {
        return TouchButtonFactory.SINGLETON;
        }
    

        public this()
        {
            this.jfields_TouchButtonFactory();
        }
    

        public virtual void defaultList()
        {
        this.list = this.LIST;
        this.toggle(false, this.LIST);
        }
    

        public virtual void toggle(bool save, BasicArrayList list)
        {
        if (!JR.same(list, BasicArrayListUtil.getInstance().getImmutableInstance()))
        {
            this.savedList = list;
            if (!(this.saved))
            {
                this.list = this.savedList;
            }
        }
        else
        {
            if (save)
            {
                if (!(this.saved))
                {
                    this.saved = true;
                    this.savedList = this.list;
                    this.list = this.LIST;
                }
                else
                {
                }
            }
            else
            {
                this.list = this.savedList;
                this.saved = false;
            }
        }
        }
    

        public virtual void setList(BasicArrayList list)
        {
        if (list == null)
        {
            { JR.Throw(new JException("Null List")); return; }
        }
        this.list = list;
        }
    

        public virtual BasicArrayList getList()
        {
        return this.list;
        }
    }
}

