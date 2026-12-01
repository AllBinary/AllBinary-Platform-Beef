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

    public class WorkFlowData
    {
        public String WORKFLOWS;
        public String WORKFLOW;
        public String NAME;
        public String DATA;
        public static WorkFlowData instance;

        static this()
        {
            WorkFlowData.instance = new WorkFlowData();
        }

        public void jfields_WorkFlowData()
        {
            this.WORKFLOWS = "WORKFLOWS";
            this.WORKFLOW = "WORKFLOW";
            this.NAME = "WORKFLOW_NAME";
            this.DATA = "WORKFLOW_DATA";
        }
    

        public static WorkFlowData getInstance()
        {
        return WorkFlowData.instance;
        }
    

        public this()
        {
            this.jfields_WorkFlowData();
        }
    }
}

