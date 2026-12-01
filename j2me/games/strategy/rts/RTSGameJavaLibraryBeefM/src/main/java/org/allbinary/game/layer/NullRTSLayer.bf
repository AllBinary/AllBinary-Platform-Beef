// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class NullRTSLayer : NullPathFindingLayer, RTSPlayerLayerInterface
    {
        public static NullRTSLayer NULL_RTS_LAYER;

        static this()
        {
            NullRTSLayer.NULL_RTS_LAYER = new NullRTSLayer();
        }

        public this()
        {
        }
    

        public override String getName()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void processInput(AllBinaryLayerManager layerManager)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void initInputProcessors()
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual GameNotificationHud getGameNotificationHud()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual ScrollSelectionForm getCurrentScrollSelectionForm()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void setCurrentScrollSelectionForm(ScrollSelectionForm currentScrollSelectionForm)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual ScrollSelectionForm getBuildingScrollSelectionForm()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual PlayerGameInput getPlayerGameInput()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void onDestroyed(DestroyedEvent destroyedEvent)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual Capital getCapital()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual RTSFormInput getRTSFormInput()
        {
        return NullRTSFormInputFactory.getInstance();
        }
    

        public virtual void add(Sound sound)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual PlayerOwnedRTSLayers getPlayerOwnedRTSLayers()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool implmentsArtificialIntelligenceCompositeInterface()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

