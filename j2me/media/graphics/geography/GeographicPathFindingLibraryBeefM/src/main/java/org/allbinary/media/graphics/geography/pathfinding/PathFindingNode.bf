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

    public class PathFindingNode
    {
        public Object parent;
        public GeographicMapCellPosition geographicMapCellPosition;

        public void jfields_PathFindingNode()
        {
            this.parent = NullUtil.getInstance().NULL_OBJECT;
            this.geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
    

        public this(Object parent, GeographicMapCellPosition geographicMapCellPosition)
        {
            this.jfields_PathFindingNode();
        this.parent = parent;
        this.setGeographicMapCellPositionP(geographicMapCellPosition);
        if (JR.same(this.geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        {
            { JR.Throw(new JException("No GeographicMapCellPosition")); return; }
        }
        }
    

        public virtual PathFindingNode getParentP()
        {
        return ((PathFindingNode)(Object)(this.parent));
        }
    

        public virtual void setGeographicMapCellPositionP(GeographicMapCellPosition geographicMapCellPosition)
        {
        this.geographicMapCellPosition = geographicMapCellPosition;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(JR.getClass(this));
        stringBuffer.append_(CommonLabels.getInstance().COLON_SEP);
        stringBuffer.append_(" Path: ");
        stringBuffer.append_(JR.toString(this.geographicMapCellPosition));
        PathFindingNode pathFindingNode = this.getParentP();
        while (pathFindingNode != null)
        {
            stringBuffer.append_(JR.toString(pathFindingNode.geographicMapCellPosition));
            stringBuffer.append_(CommonSeps.getInstance().SPACE);
            pathFindingNode = pathFindingNode.getParentP();
        }
        return JR.toString(stringBuffer);
        }
    }
}

