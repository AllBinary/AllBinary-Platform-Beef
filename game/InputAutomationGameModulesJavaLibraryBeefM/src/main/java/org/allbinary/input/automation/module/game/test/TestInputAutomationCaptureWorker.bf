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

    public class TestInputAutomationCaptureWorker : AbstractInputAutomationWorker
    {
        public LogUtil logUtil;
        public GenericProfileActions genericProfileActions;
        public String MESSAGE;
        public String PROCESS_DATA_WORKER_RESULTS;
        public String IMAGE_AVAILABLE_SO_PROCESSING;
        public String IMAGE_NOT_AVAILABLE;

        public void jfields_TestInputAutomationCaptureWorker()
        {
            this.logUtil = LogUtil.getInstance();
            this.MESSAGE = "GenericInputAutomationCaptureWorker";
            this.PROCESS_DATA_WORKER_RESULTS = "processDataWorkerResults";
            this.IMAGE_AVAILABLE_SO_PROCESSING = "Image Available so processing";
            this.IMAGE_NOT_AVAILABLE = "Image Not Available";
        }
    

        public this(InputAutomationActionInterface inputAutomationActionInterface, GenericProfileActions genericProfileActions, ImageComparatorConstraintsInterface imageComparatorConstraintsInterface, MotionRectangleConstraintsInterface motionRectangleConstraintsInterface) : base(inputAutomationActionInterface)
        {
            this.jfields_TestInputAutomationCaptureWorker();
        
        this.logUtil.putF(this.MESSAGE, this, this.commonStrings.CONSTRUCTOR);
        this.setGenericProfileActions(genericProfileActions);
        }
    

        public virtual void processDataWorkerResults()
        {
        J2SECacheInterface cacheInterface = ((J2SECacheInterface)(Object)(CapturedBufferedImagesCacheSingleton.getInstance()));
        if (cacheInterface.keySet().size() > 0)
        {
            this.logUtil.putF(this.IMAGE_AVAILABLE_SO_PROCESSING, this, this.PROCESS_DATA_WORKER_RESULTS);
            Object anyType = cacheInterface.keySet().toArray()[0];
            HashMap hashMap = this.getGenericProfileActions().getHashMap();
            Set set = hashMap.keySet();
            Object[] actionNameArray = set.toArray();
            int32 size = ((int32)actionNameArray.Count);
            for (int32 index = 0; index < size; index++)
            {
                String actionNameString = ((String)(Object)(actionNameArray[index]));
                GenericProfileAction genericProfileAction = ((GenericProfileAction)(Object)(hashMap.get(actionNameString)));
                GenericProfileActionScript genericProfileActionScript = genericProfileAction.getGenericProfileActionScript();
                BasicArrayList vector = genericProfileActionScript.getProfileActionConditionInterfaceVector();
            }
            cacheInterface.get(anyType);
        }
        else
        {
            this.logUtil.putF(this.IMAGE_NOT_AVAILABLE, this, this.PROCESS_DATA_WORKER_RESULTS);
        }
        }
    

        public override void process()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
        this.startDataWorkers();
        this.processDataWorkerResults();
        }
    

        public virtual GenericProfileActions getGenericProfileActions()
        {
        return this.genericProfileActions;
        }
    

        public virtual void setGenericProfileActions(GenericProfileActions genericProfileActions)
        {
        this.genericProfileActions = genericProfileActions;
        }
    }
}

