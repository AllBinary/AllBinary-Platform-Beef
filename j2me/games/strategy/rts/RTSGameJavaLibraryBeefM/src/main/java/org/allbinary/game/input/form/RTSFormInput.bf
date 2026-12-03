// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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

    public class RTSFormInput
    {
        public LogUtil logUtil;
        public GroupCommonFactory groupCommonFactory;
        public ABHashtable hashtable;
        public CollidableDestroyableDamageableLayer[] newUnconstructedRTSLayerInterfaceArray;
        public Group[] groupInterfaceArray;
        public GeographicMapCellPosition selectedGeographicCellPosition;
        public bool stickyItemSelected;
        public int32 selectedStickyItemIndex;
        public ABCustomItem selectedStickyItem;

        public void jfields_RTSFormInput()
        {
            this.logUtil = LogUtil.getInstance();
            this.groupCommonFactory = GroupCommonFactory.getInstance();
            this.hashtable = StdUtil.getInstance().createHashtable();
            this.newUnconstructedRTSLayerInterfaceArray = new CollidableDestroyableDamageableLayer[7];
            this.selectedGeographicCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            this.selectedStickyItem = ABCustomItem.getNullInstance();
        }
    

        public this(Group[] groupInterfaceArray)
        {
            this.jfields_RTSFormInput();
        int32 size = ((int32)this.newUnconstructedRTSLayerInterfaceArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            this.newUnconstructedRTSLayerInterfaceArray[index] = CollidableDestroyableDamageableLayer.getNullInstance();
        }
        this.groupInterfaceArray = groupInterfaceArray;
        this.hashtable.put(DirectionFactory.getInstance().NAME, DirectionFactory.getInstance().DOWN);
        if (groupInterfaceArray != null)
        {
            this.hashtable.put(this.groupCommonFactory.ID, groupInterfaceArray);
        }
        }
    

        public virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        }
    

        public virtual void processAtPoint(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
        {
        int32 index = this.getIndexAt(rtsPlayerLayerInterface, point);
        if (index < 0)
        {
            return;
        }
        ScrollSelectionForm scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        ABCustomItem item = scrollSelectionForm.get(index);
        if (item == null)
        {
            return;
        }
        this.processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
        }
    

        public virtual void process(AllBinaryLayerManager layerManager)
        {
        this.setAllBinaryGameLayerManager(((AllBinaryGameLayerManager)(Object)(layerManager)));
        }
    

        public virtual void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int32 index)
        {
        }
    

        public virtual bool processSticky(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
        {
        int32 index = this.getIndexAt(rtsPlayerLayerInterface, point);
        if (index < 0)
        {
            return false;
        }
        ScrollSelectionForm scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        ABCustomItem item = scrollSelectionForm.get(index);
        if (item == null)
        {
            return false;
        }
        this.processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index);
        return true;
        }
    

        public virtual void processStickyGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int32 index)
        {
        }
    

        public virtual ABCustomItem getItemAt(RTSPlayerLayerInterface rtsPlayerLayerInterface, GPoint point)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_("Point: ").append_(StringUtil.getInstance().toString(point))), this, "getItemAt");
        ScrollSelectionForm scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        return scrollSelectionForm.getSelectedItem(point);
        }
    

        public virtual int32 getIndexAt(RTSPlayerLayerInterface rtsPlayerLayerInterface, GPoint point)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_("Point: ").append_(StringUtil.getInstance().toString(point))), this, "getItemAt");
        ScrollSelectionForm scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm();
        return scrollSelectionForm.getSelectedIndexForPoint(point);
        }
    

        public virtual CollidableDestroyableDamageableLayer getInstance(AllBinaryLayerManager layerManager, ABCustomItem aItem, GeographicMapCellPosition geographicMapCellPosition)
        {
        LayerInterfaceFactoryImageItem item = ((LayerInterfaceFactoryImageItem)(Object)(aItem));
        LayerInterfaceFactoryInterface layerInterfaceFactoryInterface = item.getLayerInterfaceFactoryInterface();
        GPoint cellPoint = geographicMapCellPosition.getPoint();
        if (layerInterfaceFactoryInterface != null)
        {
            this.hashtable.put(AllBinaryGameLayerManager.ID, layerManager);
            return ((RTSLayer)(Object)(layerInterfaceFactoryInterface.getNextInstance(this.getHashtable(), cellPoint.getX(), cellPoint.getY(), cellPoint.getZ())));
        }
        return CollidableDestroyableDamageableLayer.getNullInstance();
        }
    

        public virtual GeographicMapCellPosition getSelectedGeographicCellPosition()
        {
        return this.selectedGeographicCellPosition;
        }
    

        public virtual void setSelectedGeographicCellPosition(GeographicMapCellPosition selectedGeographicCellPosition)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_("Selected GeographicMapCellPosition: ").append_(JR.toString(selectedGeographicCellPosition))), this, "setSelectedGeographicCellPosition");
        this.selectedGeographicCellPosition = selectedGeographicCellPosition;
        }
    

        public virtual bool isStickyItemSelected()
        {
        return this.stickyItemSelected;
        }
    

        public virtual void setStickyItemSelected(bool stickyItemSelected)
        {
        this.stickyItemSelected = stickyItemSelected;
        }
    

        public virtual ABCustomItem getSelectedStickyItem()
        {
        return this.selectedStickyItem;
        }
    

        public virtual void setSelectedStickyItem(ABCustomItem selectedStickyItem)
        {
        this.selectedStickyItem = selectedStickyItem;
        }
    

        public virtual int32 getSelectedStickyItemIndex()
        {
        return this.selectedStickyItemIndex;
        }
    

        public virtual void setSelectedStickyItemIndex(int32 selectedStickyItemIndex)
        {
        this.selectedStickyItemIndex = selectedStickyItemIndex;
        }
    

        public virtual ABHashtable getHashtable()
        {
        return this.hashtable;
        }
    }
}

