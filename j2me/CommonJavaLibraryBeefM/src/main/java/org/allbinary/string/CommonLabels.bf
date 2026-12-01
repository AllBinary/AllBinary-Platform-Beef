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

    public class CommonLabels
    {
        public String WIDTH_LABEL;
        public String HEIGHT_LABEL;
        public String END_LABEL;
        public String TOTAL_LABEL;
        public String INDEX_LABEL;
        public String START_LABEL;
        public String COMMAND_LABEL;
        public String NAME_LABEL;
        public String START;
        public String ELAPSED;
        public String CURRENT;
        public String NEXT;
        public String ITEM_LABEL;
        public String RESULT_;
        public String COLON_SEP;
        public static CommonLabels instance;

        static this()
        {
            CommonLabels.instance = new CommonLabels();
        }

        public this()
        {
            this.jfields_CommonLabels();
        }

        public void jfields_CommonLabels()
        {
            this.WIDTH_LABEL = " Width: ";
            this.HEIGHT_LABEL = " Height: ";
            this.END_LABEL = "End: ";
            this.TOTAL_LABEL = "Total: ";
            this.INDEX_LABEL = "index: ";
            this.START_LABEL = "Start: ";
            this.COMMAND_LABEL = "Command: ";
            this.NAME_LABEL = "Name: ";
            this.START = this.START_LABEL;
            this.ELAPSED = " Elapsed: ";
            this.CURRENT = " Current: ";
            this.NEXT = "Next";
            this.ITEM_LABEL = "Item: ";
            this.RESULT_ = "Result: ";
            this.COLON_SEP = ": ";
        }
    

        public static CommonLabels getInstance()
        {
        return CommonLabels.instance;
        }
    }
}

