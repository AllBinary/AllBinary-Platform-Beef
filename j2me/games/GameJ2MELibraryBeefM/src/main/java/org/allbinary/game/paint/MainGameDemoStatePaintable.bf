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

    public class MainGameDemoStatePaintable : Paintable
    {
        public Paintable ownershipPaintableInterface;
        public Paintable menuPaintableInterface;
    

        public this(Paintable ownershipPaintableInterface, Paintable menuPaintableInterface)
        {
        this.ownershipPaintableInterface = ownershipPaintableInterface;
        this.menuPaintableInterface = menuPaintableInterface;
        }
    

        public override void paint(Graphics graphics)
        {
        this.menuPaintableInterface.paint(graphics);
        this.ownershipPaintableInterface.paint(graphics);
        }
    

        public virtual Paintable getOwnershipPaintableInterface()
        {
        return this.ownershipPaintableInterface;
        }
    

        public virtual Paintable getMenuPaintableInterface()
        {
        return this.menuPaintableInterface;
        }
    }
}

