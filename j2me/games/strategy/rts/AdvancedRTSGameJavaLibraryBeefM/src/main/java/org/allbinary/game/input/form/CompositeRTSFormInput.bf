// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class CompositeRTSFormInput : RTSFormInput
    {
        public RTSFormInput[] rtsFormInputArray;
        public int32[] itemIndex;
        public bool isPrimaryWaypointCreator;
    

        public this(Group[] groupInterface, bool isPrimaryWaypointCreator, int32[] itemIndex) : base(groupInterface)
        {
        
        this.itemIndex = itemIndex;
        this.isPrimaryWaypointCreator = isPrimaryWaypointCreator;
        this.rtsFormInputArray = new RTSFormInput[2];
        this.rtsFormInputArray[0] = new WaypointRTSFormInput(this.groupInterfaceArray, isPrimaryWaypointCreator);
        this.rtsFormInputArray[1] = new UnitRTSFormInput(this.groupInterfaceArray);
        }
    

        public override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        base.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(allBinaryGameLayerManager));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        int32 size = ((int32)this.rtsFormInputArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            this.rtsFormInputArray[index].setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        }
        }
    

        public override void processAtPoint(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
        {
        ScrollSelectionForm scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        int32 index = scrollSelectionForm.getSelectedIndexForPoint(point);
        if (this.isStickyItemSelected() && (JR.same(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance())))
        {
            if (this.getSelectedStickyItemIndex() <= this.itemIndex[0])
            {
                this.rtsFormInputArray[0].processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
            }
        }
        else if (index > this.itemIndex[0])
        {
            this.rtsFormInputArray[1].processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
        }
        }
    

        public override void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int32 index)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.str(CommonLabels.getInstance().INDEX_LABEL), JR.str(index)), " > "), JR.str(this.itemIndex[0])), this, commonStrings.PROCESS);
        if (this.isStickyItemSelected() && (JR.same(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance())))
        {
            if (this.getSelectedStickyItemIndex() <= this.itemIndex[0])
            {
                this.rtsFormInputArray[0].processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
            }
        }
        else if (index > this.itemIndex[0])
        {
            this.rtsFormInputArray[1].processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
        }
        }
    

        public override bool processSticky(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
        {
        return this.rtsFormInputArray[0].processSticky(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point);
        }
    

        public override void processStickyGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int32 index)
        {
        this.rtsFormInputArray[0].processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
        }
    

        public override int32 getSelectedStickyItemIndex()
        {
        return this.rtsFormInputArray[0].getSelectedStickyItemIndex();
        }
    

        public override bool isStickyItemSelected()
        {
        return this.rtsFormInputArray[0].isStickyItemSelected();
        }
    

        public override void setStickyItemSelected(bool stickyItemSelected)
        {
        this.rtsFormInputArray[0].setStickyItemSelected(stickyItemSelected);
        }
    

        public override ABCustomItem getSelectedStickyItem()
        {
        return this.rtsFormInputArray[0].getSelectedStickyItem();
        }
    

        public override void setSelectedStickyItem(ABCustomItem selectedStickyItem)
        {
        this.rtsFormInputArray[0].setSelectedStickyItem(selectedStickyItem);
        }
    }
}

