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

    public class Grid
    {
        public GPoint grid;
        public bool isGridOn;
        public bool isGridPossible;
        public int32 zoom;
        public bool isChanged;

        public void jfields_Grid()
        {
            this.isGridOn = true;
            this.isGridPossible = false;
            this.zoom = 3;
            this.isChanged = true;
        }
    

        public this()
        {
            this.jfields_Grid();
        }
    

        public this(Grid grid)
        {
            this.jfields_Grid();
        this.grid = grid.grid;
        this.showGrid(grid.isGridOn);
        this.isGridPossible = grid.isGridPossible;
        this.setZoom(grid.getZoom());
        }
    

        public virtual bool isGridOn()
        {
        return this.isGridOn;
        }
    

        public virtual bool isGridPossible()
        {
        return this.isGridPossible;
        }
    

        public virtual GPoint getGrid()
        {
        return this.grid;
        }
    

        public virtual int32 getZoom()
        {
        return this.zoom;
        }
    

        public virtual void showGrid(bool value)
        {
        this.isGridOn = value;
        }
    

        public virtual void setZoom(int32 zoom)
        {
            var zoom = zoom;
        this.zoom = zoom;
        if (this.zoom < 1)
        {
            zoom = 1;
        }
        this.isChanged = true;
        }
    }
}

