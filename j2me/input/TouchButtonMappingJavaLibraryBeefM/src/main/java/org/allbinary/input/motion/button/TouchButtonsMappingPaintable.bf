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

    public class TouchButtonsMappingPaintable : Paintable
    {
        public LogUtil logUtil;
        public int32 foregroundColor;
        public Paintable[][] paintableTable;
        public TouchButtonLocationHelper touchButtonLocationHelper;

        public void jfields_TouchButtonsMappingPaintable()
        {
            this.logUtil = LogUtil.getInstance();
            this.paintableTable = JR.newArray2<Paintable>(0, 0);
            this.touchButtonLocationHelper = new TouchButtonLocationHelper();
        }
    

        public this(BasicColor basicColor)
        {
            this.jfields_TouchButtonsMappingPaintable();
        this.foregroundColor = basicColor.intValue();
        this.init();
        }
    

        public void init()
        {
        {
            this.paintableTable = this.createPaintableTable();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "updateRectangle", e);
        }
        }
    

        public Paintable[][] createPaintableTable()
        {
        int32 totalColumns = this.touchButtonLocationHelper.getTotalColumns();
        int32 totalRows = this.touchButtonLocationHelper.getTotalRows();
        Paintable[][] paintableTable = JR.newArray2<Paintable>(totalColumns, totalRows);
        CellPositionFactory cellPositionFactory = CellPositionFactory.getInstance();
        CommonButtons commonButtons = CommonButtons.getInstance();
        for (int32 index = totalColumns - 1; index >= 0; index--)
        {
            for (int32 rowIndex = totalRows - 1; rowIndex >= 0; rowIndex--)
            {
                this.paintableTable[index][rowIndex] = TouchButton.createButton(BasicTouchInputFactory.getInstance().NONE, TouchButtonBlankResource.getInstance(), commonButtons.NORMAL_BUTTON, cellPositionFactory.getInstanceColRow(index, rowIndex), this.touchButtonLocationHelper.getColumnsRemainderHalf(), this.touchButtonLocationHelper.getRowsRemainderHalf());
            }
        }
        return paintableTable;
        }
    

        public override void paint(Graphics graphics)
        {
        int32 totalColumns = this.touchButtonLocationHelper.getTotalColumns();
        int32 totalRows = this.touchButtonLocationHelper.getTotalRows();
        for (int32 index = totalColumns - 1; index >= 0; index--)
        {
            for (int32 rowIndex = totalRows - 1; rowIndex >= 0; rowIndex--)
            {
                this.paintableTable[index][rowIndex].paint(graphics);
            }
        }
        }
    }
}

