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

    public class ToolFactory
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public GraphicsItemInterfaceFactoryInterface selectedTool;
        public String tool;
        public String SELECTED_LABEL;
        public static ToolFactory instance;

        static this()
        {
            ToolFactory.instance = new ToolFactory();
        }

        public this()
        {
            this.jfields_ToolFactory();
        }

        public void jfields_ToolFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.selectedTool = null;
            this.tool = null;
            this.SELECTED_LABEL = "Selected: ";
        }
    

        public static ToolFactory getInstance()
        {
        return ToolFactory.instance;
        }
    

        public virtual void setSelectedTool(String tool)
        {
        {
            StatusFactory.getInstance().setStatus(JR.cat(JR.str(this.SELECTED_LABEL), JR.str(tool)));
            this.tool = tool;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "setSelectionTool", e);
        }
        }
    

        public virtual GraphicsItemInterfaceFactoryInterface getSelectedToolFactory()
        {
        StatusFactory.getInstance().setStatus(JR.cat("Tool In Use: ", JR.str(this.tool)));
        if (this.tool != null)
        {
            this.selectedTool = GraphicItemFactory.getInstance().getInstance(this.tool);
            this.logUtil.putF(JR.cat("New Tool: ", JR.str(this.selectedTool)), this, "getSelectedToolFactory");
            return this.selectedTool;
        }
        else
        {
            return null;
        }
        }
    }
}

