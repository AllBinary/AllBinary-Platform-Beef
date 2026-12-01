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

    public class BasicLayerProcessor
    {
        public LogUtil logUtil;
        public BasicArrayList list;
        public static BasicLayerProcessor NULL_LAYER_PROCESSOR;

        static this()
        {
            BasicLayerProcessor.NULL_LAYER_PROCESSOR = new BasicLayerProcessor();
        }

        public void jfields_BasicLayerProcessor()
        {
            this.logUtil = LogUtil.getInstance();
            this.list = new BasicArrayListD();
        }
    

        public this()
        {
            this.jfields_BasicLayerProcessor();
        }
    

        public virtual void add(AllBinaryLayer layerInterface)
        {
        if (!(this.list.contains(layerInterface)))
        {
            this.list.add(layerInterface);
        }
        }
    

        public virtual void process(AllBinaryLayerManager allBinaryLayerManager)
        {
        { JR.Throw(new JException(CommonStrings.getInstance().NOT_IMPLEMENTED)); return; }
        }
    

        public virtual BasicArrayList getList()
        {
        return this.list;
        }
    }
}

