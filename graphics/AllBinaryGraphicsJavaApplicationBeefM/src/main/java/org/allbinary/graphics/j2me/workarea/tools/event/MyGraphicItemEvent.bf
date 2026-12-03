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

    public class MyGraphicItemEvent : EventObject
    {
    

        public this(Object source) : base(source)
        {
        
        }
    

        public virtual Object getSource()
        {
        return base.getSource();
        }
    

        public override String toString()
        {
        return base.toString();
        }
    

        public virtual String getCommand()
        {
        MyGraphicItemEventSource myEventSource = ((MyGraphicItemEventSource)(Object)(this.getSource()));
        return myEventSource.getCommand();
        }
    

        public virtual MutableTreeNode getTreeNode()
        {
        MyGraphicItemEventSource myEventSource = ((MyGraphicItemEventSource)(Object)(this.getSource()));
        return myEventSource.getTreeNode();
        }
    

        public virtual double getAngle()
        {
        MyGraphicItemEventSource myEventSource = ((MyGraphicItemEventSource)(Object)(this.getSource()));
        return myEventSource.getAngle();
        }
    }
}

