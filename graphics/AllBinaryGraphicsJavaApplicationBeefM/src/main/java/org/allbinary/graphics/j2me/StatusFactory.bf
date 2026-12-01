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

    public class StatusFactory
    {
        public LogUtil logUtil;
        public String SETSTATUS;
        public String STATUS_LABEL;
        public static StatusFactory instance;

        static this()
        {
            StatusFactory.instance = new StatusFactory();
        }

        public this()
        {
            this.jfields_StatusFactory();
        }

        public void jfields_StatusFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.SETSTATUS = "setStatus";
            this.STATUS_LABEL = "Status: ";
        }
    

        public static StatusFactory getInstance()
        {
        return StatusFactory.instance;
        }
    

        public virtual void setStatusNoLog(String status)
        {
        MyFrame.statusJLabel.setText(status);
        }
    

        public virtual void setStatus(String status)
        {
        this.setStatusNoLog(status);
        this.logUtil.putF(JR.cat(JR.str(this.STATUS_LABEL), JR.str(status)), this, this.SETSTATUS);
        }
    }
}

