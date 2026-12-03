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

    public class GenericInputAutomationWorker : AbstractInputAutomationWorker
    {
        public LogUtil logUtil;
        public String PROCESS_DATA_WORKER_RESULTS;
        public Object lastFrame;
        public Object frame;
        public GenericProfile genericProfile;

        public void jfields_GenericInputAutomationWorker()
        {
            this.logUtil = LogUtil.getInstance();
            this.PROCESS_DATA_WORKER_RESULTS = "processDataWorkerResults";
            this.lastFrame = JR.boxLong(-1);
        }
    

        public this(InputAutomationActionInterface inputAutomationActionInterface, GenericProfile genericProfile, MotionRectangleConstraintsInterface motionRectangleConstraintsInterface, ImageComparatorConstraintsInterface imageComparatorConstraintsInterface) : base(inputAutomationActionInterface)
        {
            this.jfields_GenericInputAutomationWorker();
        
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.setCaptureWorker(GenericProfileCaptureWorkerFactory.getInstance(genericProfile));
        this.setInputAutomationActionInterface(inputAutomationActionInterface);
        this.setImageComparisonWorker(new ImageComparisonWorker(imageComparatorConstraintsInterface));
        this.setMotionRectanglesWorker(new MotionRectanglesWorker(motionRectangleConstraintsInterface));
        this.setGenericProfile(genericProfile);
        BasicArrayList vector = this.getGenericProfile().getGenericProfileDataWorkerTypeVector();
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            GenericProfileDataWorkerType genericProfileDataWorkerType = ((GenericProfileDataWorkerType)(Object)(vector.get(index)));
            this.logUtil.putF(JR.cat("Adding Listener: ", JR.str(genericProfileDataWorkerType)), this, this.commonStrings.CONSTRUCTOR);
            if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.COMPARISON))
            {
                this.getCaptureWorker().addListenerInterface(this.getImageComparisonWorker());
            }
            else if (JR.same(genericProfileDataWorkerType, GenericProfileDataWorkerType.MOTION))
            {
                this.getImageComparisonWorker().addListenerInterface(this.getMotionRectanglesWorker());
            }
        }
        }
    

        public virtual void processDataWorkerResults()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.PROCESS_DATA_WORKER_RESULTS);
        this.waitForDataWorkers();
        J2SECacheInterface cacheInterface = ((J2SECacheInterface)(Object)(CapturedBufferedImagesCacheSingleton.getInstance()));
        Object[] keyArray = cacheInterface.keySet().toArray();
        if (((int32)keyArray.Count) > 0)
        {
            this.logUtil.putF("Image Available", this, this.PROCESS_DATA_WORKER_RESULTS);
            this.setFrame(((Object)(keyArray[((int32)keyArray.Count) - 1])));
            if (this.getFrame() > this.lastFrame)
            {
                this.logUtil.putF(JR.cat("Processing new frame: ", JR.str(this.getFrame())), this, this.PROCESS_DATA_WORKER_RESULTS);
                HashMap hashMap = this.getGenericProfile().getGenericProfileActions().getHashMap();
                Set set = hashMap.keySet();
                this.logUtil.putF(JR.cat(JR.cat("Processing ", JR.str(set.size())), "Actions"), this, this.PROCESS_DATA_WORKER_RESULTS);
                Object[] actionNameArray = set.toArray();
                int32 size = ((int32)actionNameArray.Count);
                for (int32 index = 0; index < size; index++)
                {
                    String actionNameString = ((String)(Object)(actionNameArray[index]));
                    this.logUtil.putF(JR.cat("Processing Action: ", JR.str(actionNameString)), this, this.PROCESS_DATA_WORKER_RESULTS);
                    GenericProfileAction genericProfileAction = ((GenericProfileAction)(Object)(hashMap.get(actionNameString)));
                    GenericProfileActionScript genericProfileActionScript = genericProfileAction.getGenericProfileActionScript();
                    BasicArrayList vector = genericProfileActionScript.getProfileActionConditionInterfaceVector();
                    CaptureWorkerUtil.processProfileActionConditions(vector, this.getFrame());
                }
                this.lastFrame = this.getFrame();
            }
        }
        else
        {
            this.logUtil.putF("Image Not Available", this, this.PROCESS_DATA_WORKER_RESULTS);
        }
        }
    

        public override void process()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
        this.startDataWorkers();
        this.processDataWorkerResults();
        }
    

        public virtual GenericProfile getGenericProfile()
        {
        return this.genericProfile;
        }
    

        public virtual void setGenericProfile(GenericProfile genericProfile)
        {
        this.genericProfile = genericProfile;
        }
    

        public virtual Object getFrame()
        {
        return this.frame;
        }
    

        public virtual void setFrame(Object frame)
        {
        this.frame = frame;
        }
    }
}

