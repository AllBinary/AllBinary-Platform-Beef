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

    public class MyGraphicItemEventSource
    {
        public String command;
        public MutableTreeNode treeNode;
        public double angle;

        public void jfields_MyGraphicItemEventSource()
        {
            this.angle = 0;
        }
    

        public this(String command, MutableTreeNode treeNode)
        {
            this.jfields_MyGraphicItemEventSource();
        this.command = command;
        this.treeNode = treeNode;
        }
    

        public this(String command, double angle, MutableTreeNode treeNode)
        {
            this.jfields_MyGraphicItemEventSource();
        this.command = command;
        this.treeNode = treeNode;
        this.setAngle(angle);
        }
    

        public virtual String getCommand()
        {
        return this.command;
        }
    

        public virtual MutableTreeNode getTreeNode()
        {
        return this.treeNode;
        }
    

        public virtual double getAngle()
        {
        return this.angle;
        }
    

        public virtual void setAngle(double angle)
        {
        this.angle = angle;
        }
    }
}

