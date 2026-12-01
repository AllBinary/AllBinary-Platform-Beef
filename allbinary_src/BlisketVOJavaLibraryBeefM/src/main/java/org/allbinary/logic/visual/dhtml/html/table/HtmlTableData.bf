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

    public class HtmlTableData
    {
        public String LEFT;
        public String RIGHT;
        public String NONE;
        public String TOP;
        public String BOTTOM;
        public String TOPBOT;
        public String SIDES;
        public String ALL;
        public String BORDERED;
        public String BASIC;
        public String ROWS;
        public String[] FRAMES;
        public static HtmlTableData instance;

        static this()
        {
            HtmlTableData.instance = new HtmlTableData();
        }

        public this()
        {
            this.jfields_HtmlTableData();
        }

        public void jfields_HtmlTableData()
        {
            this.LEFT = CommonStrings.getInstance().LEFT;
            this.RIGHT = CommonStrings.getInstance().RIGHT;
            this.NONE = "none";
            this.TOP = "top";
            this.BOTTOM = "bottom";
            this.TOPBOT = "topbot";
            this.SIDES = "sides";
            this.ALL = "all";
            this.BORDERED = "border";
            this.BASIC = "basic";
            this.ROWS = "rows";
            this.FRAMES = new String[] (this.NONE, this.TOP, this.BOTTOM, this.TOPBOT, this.SIDES, this.ALL, this.BORDERED);
        }
    

        public static HtmlTableData getInstance()
        {
        return HtmlTableData.instance;
        }
    }
}

