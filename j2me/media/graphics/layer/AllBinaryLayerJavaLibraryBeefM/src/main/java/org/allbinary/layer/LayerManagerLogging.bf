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

    public class LayerManagerLogging : LayerManagerLoggingBase
    {
        public LogUtil logUtil;
        public StringMaker stringBuilder;
        public String APPEND;
        public String APPEND_;
        public String _AT_;
        public String ATTEMPT_REMOVE_;
        public String REMOVE_;
        public String REMOVE;
        public String DID_NOT_REMOVE;
        public String CLEAR;
        public static LayerManagerLogging instance;
        public static bool removeFailed;

        static this()
        {
            LayerManagerLogging.instance = new LayerManagerLogging();
            LayerManagerLogging.removeFailed = false;
        }

        public this()
        {
            this.jfields_LayerManagerLogging();
        }

        public void jfields_LayerManagerLogging()
        {
            this.logUtil = LogUtil.getInstance();
            this.stringBuilder = new StringMaker();
            this.APPEND = "append";
            this.APPEND_ = " append: ";
            this._AT_ = " at: ";
            this.ATTEMPT_REMOVE_ = " Remove Attempt: ";
            this.REMOVE_ = " Remove: ";
            this.REMOVE = "remove";
            this.DID_NOT_REMOVE = " Did not remove: ";
            this.CLEAR = " Clear List";
        }
    

        public static LayerManagerLogging getInstance()
        {
        return LayerManagerLogging.instance;
        }
    

        public override void append_(AllBinaryLayer layerInterface)
        {
        this.stringBuilder.delete_(0, this.stringBuilder.length());
        this.logUtil.putF(JR.toString(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append_(this.APPEND_).append_(layerInterface.getName())), this, this.APPEND);
        }
    

        public override void appendAt(AllBinaryLayer layerInterface, int32 index)
        {
        this.stringBuilder.delete_(0, this.stringBuilder.length());
        this.logUtil.putF(JR.toString(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append_(this.APPEND_).append_(layerInterface.getName()).append_(this._AT_).appendint(index)), this, this.APPEND);
        }
    

        public override void remove(AllBinaryLayer layerInterface)
        {
        if (layerInterface == null)
        {
            this.stringBuilder.delete_(0, this.stringBuilder.length());
            this.logUtil.putF(JR.toString(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append_(this.ATTEMPT_REMOVE_).append_(StringUtil.getInstance().toString(layerInterface))), this, this.REMOVE);
        }
        else
        {
            this.stringBuilder.delete_(0, this.stringBuilder.length());
            this.logUtil.putF(JR.toString(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append_(this.ATTEMPT_REMOVE_).append_(layerInterface.getName())), this, this.REMOVE);
        }
        }
    

        public override void removeResult(LayerManager layerManager, AllBinaryLayer layerInterface, bool result)
        {
        if (layerInterface == null)
        {
            this.stringBuilder.delete_(0, this.stringBuilder.length());
            this.logUtil.putF(JR.toString(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append_(this.REMOVE_).append_(StringUtil.getInstance().toString(layerInterface))), this, this.REMOVE);
        }
        else if (result)
        {
            if (LayerManagerLogging.removeFailed)
            {
                this.stringBuilder.delete_(0, this.stringBuilder.length());
                this.logUtil.putF(JR.toString(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append_(this.REMOVE_).append_(layerInterface.getName())), this, this.REMOVE);
            }
        }
        else
        {
            this.stringBuilder.delete_(0, this.stringBuilder.length());
            this.logUtil.putF(JR.toString(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append_(this.DID_NOT_REMOVE).append_(layerInterface.getName())), this, this.REMOVE);
            LayerManagerLogging.removeFailed = true;
        }
        }
    

        public void log(LayerManager layerManager)
        {
        this.stringBuilder.delete_(0, this.stringBuilder.length());
        int32 size = layerManager.getSize();
        CommonSeps commonSeps = CommonSeps.getInstance();
        this.stringBuilder.append_(JInteger.toHexString(TsUtil.getInstance().hashCode(layerManager))).append_(commonSeps.COLON_SEP);
        this.stringBuilder.appendint(size).append_(commonSeps.COLON_SEP);
        AllBinaryLayer allBinaryLayer = null;
        for (int32 index = 0; index < size; index++)
        {
            allBinaryLayer = (((AllBinaryLayer)(Object)(layerManager.getLayerAt(index))));
            this.stringBuilder.append_(allBinaryLayer.getName()).append_(commonSeps.COMMA);
        }
        this.logUtil.putF(JR.toString(this.stringBuilder), this, this.REMOVE);
        }
    

        public override void clear()
        {
        this.stringBuilder.delete_(0, this.stringBuilder.length());
        this.logUtil.putF(JR.toString(this.stringBuilder.appendint(TsUtil.getInstance().hashCode(this)).append_(this.CLEAR)), this, this.CLEAR);
        }
    }
}

