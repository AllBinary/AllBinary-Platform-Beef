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

    public class CommonStateStrings
    {
        public String CONTEXT;
        public String FINISH;
        public String CREATE;
        public String START;
        public String RESTART;
        public String RESUME;
        public String PAUSE;
        public String STOP;
        public String DESTROY;
        public String BIND;
        public String ON_SAVE_INSTANCE_STATE;
        public String ON_START_COMMAND;
        public static CommonStateStrings instance;

        static this()
        {
            CommonStateStrings.instance = new CommonStateStrings();
        }

        public this()
        {
            this.jfields_CommonStateStrings();
        }

        public void jfields_CommonStateStrings()
        {
            this.CONTEXT = "Context: ";
            this.FINISH = "finish";
            this.CREATE = "onCreate";
            this.START = "onStart";
            this.RESTART = "onRestart";
            this.RESUME = "onResume";
            this.PAUSE = "onPause";
            this.STOP = "onStop";
            this.DESTROY = "onDestroy";
            this.BIND = "onBind";
            this.ON_SAVE_INSTANCE_STATE = "onSaveInstanceState";
            this.ON_START_COMMAND = "onStartCommand";
        }
    

        public static CommonStateStrings getInstance()
        {
        return CommonStateStrings.instance;
        }
    }
}

