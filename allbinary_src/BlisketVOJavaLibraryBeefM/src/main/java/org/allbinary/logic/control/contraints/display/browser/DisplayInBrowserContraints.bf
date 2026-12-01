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

    public class DisplayInBrowserContraints : DisplayInBrowserContraintsInterface
    {
        public bool frameable;
        public bool mountable;
        public bool quickFrameable;
        public String mountedLink;
    

        public this(Node node)
        {
        }
    

        public virtual bool isMountable()
        {
        return this.mountable;
        }
    

        public virtual void setMountable(bool mountable)
        {
        this.mountable = mountable;
        }
    

        public virtual bool isFrameable()
        {
        return this.frameable;
        }
    

        public virtual void setFrameable(bool frameable)
        {
        this.frameable = frameable;
        }
    

        public virtual bool isQuickFrameable()
        {
        return this.quickFrameable;
        }
    

        public virtual void setQuickFrameable(bool quickFrameable)
        {
        this.quickFrameable = quickFrameable;
        }
    

        public virtual String getMountedLink()
        {
        return this.mountedLink;
        }
    

        public virtual void setMountedLink(String mountedLink)
        {
        this.mountedLink = mountedLink;
        }
    }
}

