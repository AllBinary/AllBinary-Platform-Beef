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

    public class CommonStrings
    {
        public String EMPTY;
        public String CREATE_IMAGE;
        public String PLEASE_WAIT;
        public String PLEASE_WAIT_FOR_SERVER;
        public String PERIODS;
        public String LOADING;
        public String CONSTRUCTOR;
        public String START;
        public String END;
        public String EXCEPTION;
        public String EXCEPTION_LABEL;
        public String CLEANUP;
        public String INIT;
        public String CLOSE;
        public String UP;
        public String DOWN;
        public String LEFT;
        public String RIGHT;
        public String[] DIRECTION_NAME;
        public String CREATE;
        public String REMOVE;
        public String UPDATE;
        public String DELETE;
        public String delete_;
        public String LOAD;
        public String SAVE;
        public String ADD;
        public String DROP;
        public String INSERT;
        public String VISIT;
        public String START_METHOD_NAME;
        public String END_METHOD_NAME;
        public String GET;
        public String PROCESS;
        public String GET_INSTANCE;
        public String GET_LIST;
        public String RUN;
        public String START_RUNNABLE;
        public String RUNNING;
        public String END_RUNNABLE;
        public String DISABLE;
        public String ENABLE;
        public String SUCCESS;
        public String FAILURE;
        public String NOT_IMPLEMENTED;
        public String UNKNOWN;
        public String ON_EVENT;
        public String IS_VALID;
        public String TOSTRING;
        public String ADD_LISTENER;
        public String REMOVE_LISTENER;
        public String SIZE;
        public static CommonStrings instance;

        static this()
        {
            CommonStrings.instance = new CommonStrings();
        }

        public this()
        {
            this.jfields_CommonStrings();
        }

        public void jfields_CommonStrings()
        {
            this.EMPTY = "Empty";
            this.CREATE_IMAGE = "createImage";
            this.PLEASE_WAIT = "Please Wait";
            this.PLEASE_WAIT_FOR_SERVER = "Please Wait Getting Data From Server...";
            this.PERIODS = "...";
            this.LOADING = "Loading...";
            this.CONSTRUCTOR = "Constructor";
            this.START = "Start";
            this.END = "End";
            this.EXCEPTION = "Exception";
            this.EXCEPTION_LABEL = "Exception: ";
            this.CLEANUP = "cleanup";
            this.INIT = "init";
            this.CLOSE = "close";
            this.UP = "up";
            this.DOWN = "down";
            this.LEFT = "left";
            this.RIGHT = "right";
            this.DIRECTION_NAME = new String[] (this.DOWN, this.LEFT, this.RIGHT, this.UP);
            this.CREATE = "Create";
            this.REMOVE = "Remove";
            this.UPDATE = "Update";
            this.DELETE = "Delete";
            this.delete_ = "delete";
            this.LOAD = "load";
            this.SAVE = "save";
            this.ADD = "Add";
            this.DROP = "Drop";
            this.INSERT = "Insert";
            this.VISIT = "visit";
            this.START_METHOD_NAME = this.START;
            this.END_METHOD_NAME = "end";
            this.GET = "get";
            this.PROCESS = "process";
            this.GET_INSTANCE = "getInstance";
            this.GET_LIST = "getList";
            this.RUN = "run";
            this.START_RUNNABLE = "Start Runnable";
            this.RUNNING = "Running";
            this.END_RUNNABLE = "End Runnable";
            this.DISABLE = "disable";
            this.ENABLE = "enable";
            this.SUCCESS = "Command Success";
            this.FAILURE = "Command Failed";
            this.NOT_IMPLEMENTED = "Not Implemented";
            this.UNKNOWN = "Unknown";
            this.ON_EVENT = "onEvent";
            this.IS_VALID = "isValid";
            this.TOSTRING = "toString";
            this.ADD_LISTENER = "addListener";
            this.REMOVE_LISTENER = "removeListener";
            this.SIZE = "size";
        }
    

        public static CommonStrings getInstance()
        {
        return CommonStrings.instance;
        }
    }
}

