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

    public class GroupLayerManagerListener : LayerManagerEventListener
    {
        public LogUtil logUtil;
        public BasicArrayList list;
        public static GroupLayerManagerListener SINGLETON;

        static this()
        {
            GroupLayerManagerListener.SINGLETON = new GroupLayerManagerListener();
        }

        public void jfields_GroupLayerManagerListener()
        {
            this.logUtil = LogUtil.getInstance();
            this.list = new BasicArrayListD();
        }
    

        public static GroupLayerManagerListener getInstance()
        {
        return GroupLayerManagerListener.SINGLETON;
        }
    

        public this()
        {
            this.jfields_GroupLayerManagerListener();
        LayerManagerEventHandler.getInstance().addListener(this);
        }
    

        public virtual void clear()
        {
        BasicArrayList groupList = null;
        int32 size = this.list.size();
        for (int32 index = size - 1; index >= 0; index--)
        {
            groupList = ((BasicArrayList)(Object)(this.list.objectArray[index]));
            groupList.clear();
        }
        }
    

        public virtual int32 getGroupSizeFromInterface(GroupInterfaceCompositeInterface groupInterfaceCompositeInterface)
        {
        Group[] groupInterfaceArray = groupInterfaceCompositeInterface.getGroupInterface();
        return this.getGroupSize(groupInterfaceArray[0]);
        }
    

        public virtual int32 getGroupSize(Group groupInterface)
        {
        int32 id = ((int32)(groupInterface.getGroupId()));
        return this.getGroupSizeById(id);
        }
    

        public virtual BasicArrayList getList(Group groupInterface)
        {
        int32 id = ((int32)(groupInterface.getGroupId()));
        return this.getListById(id);
        }
    

        public BasicArrayList getListById(int32 groupId)
        {
        BasicArrayList groupList = ((BasicArrayList)(Object)(this.list.objectArray[groupId]));
        return groupList;
        }
    

        public int32 getGroupSizeById(int32 groupId)
        {
        BasicArrayList groupList = ((BasicArrayList)(Object)(this.list.objectArray[groupId]));
        int32 size = groupList.size();
        return size;
        }
    

        public virtual bool areAllOtherGroupsEmpty(Group groupInterface)
        {
        int32 id = ((int32)(groupInterface.getGroupId()));
        int32 size = this.list.size();
        for (int32 index = size - 1; index >= 0; index--)
        {
            if (id != index)
            {
                int32 groupSize = this.getGroupSizeById(index);
                if (groupSize != 0)
                {
                    this.logUtil.putF(JR.toString(new StringMaker().append_("Group Size: ").appendint(groupSize)), this, "areAllOtherGroupsEmpty");
                    return false;
                }
            }
        }
        return true;
        }
    

        public bool isIdInList(int32 id, BasicArrayList excludeGroupList)
        {
        int32 size = excludeGroupList.size();
        Group[] groupInterfaceArray = null;
        Group groupInterface = null;
        int32 groupId = 0;
        for (int32 index = size - 1; index >= 0; index--)
        {
            groupInterfaceArray = ((Group[])(Object)(excludeGroupList.objectArray[index]));
            int32 size2 = ((int32)groupInterfaceArray.Count);
            for (int32 index2 = 0; index2 < size2; index2++)
            {
                groupInterface = groupInterfaceArray[index2];
                groupId = ((int32)(groupInterface.getGroupId()));
                if (groupId == id)
                {
                    return true;
                }
            }
        }
        return false;
        }
    

        public virtual bool areAllOtherGroupsLessThan(BasicArrayList excludeGroupList, int32 maxSize)
        {
        int32 size = this.list.size();
        for (int32 index = size - 1; index >= 0; index--)
        {
            if (!(this.isIdInList(index, excludeGroupList)))
            {
                int32 groupSize = this.getGroupSizeById(index);
                if (groupSize >= maxSize)
                {
                    return false;
                }
            }
        }
        return true;
        }
    

        public virtual void init(int32 total)
        {
        while (this.list.size() <= (total + 1))
        {
            this.list.add(new BasicArrayListD());
        }
        }
    

        public override void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public override void onCreateLayerManagerEvent(LayerManagerEvent layerManagerEvent)
        {
        AllBinaryLayer layerInterface = layerManagerEvent.getLayerInterface();
        Group[] groupInterfaceArray = layerInterface.getGroupInterface();
        int32 size = ((int32)groupInterfaceArray.Count);
        int32 id = 0;
        BasicArrayList groupList = null;
        for (int32 index = 0; index < size; index++)
        {
            id = ((int32)(groupInterfaceArray[index].getGroupId()));
            groupList = ((BasicArrayList)(Object)(this.list.objectArray[id]));
            if (groupList == null)
            {
                this.logUtil.putF(JR.toString(new StringMaker().append_("id: ").appendint(id)), this, "onCreateLayerManagerEvent");
            }
            if (!(groupList.contains(layerInterface)))
            {
                groupList.add(layerInterface);
            }
            else
            {
            }
        }
        }
    

        public override void onDeleteLayerManagerEvent(LayerManagerEvent layerManagerEvent)
        {
        AllBinaryLayer layerInterface = layerManagerEvent.getLayerInterface();
        Group[] groupInterfaceArray = layerInterface.getGroupInterface();
        int32 size = ((int32)groupInterfaceArray.Count);
        int32 id = 0;
        BasicArrayList groupList = null;
        for (int32 index = 0; index < size; index++)
        {
            id = ((int32)(groupInterfaceArray[index].getGroupId()));
            groupList = ((BasicArrayList)(Object)(this.list.objectArray[id]));
            groupList.remove(layerInterface);
        }
        }
    

        public virtual void log()
        {
        StringMaker stringBuffer = new StringMaker();
        String GROUP = "Group: ";
        String SPACE = CommonSeps.getInstance().SPACE;
        String TOTAL_LABEL = CommonLabels.getInstance().TOTAL_LABEL;
        int32 size = this.list.size();
        for (int32 index = size - 1; index >= 0; index--)
        {
            BasicArrayList groupList = ((BasicArrayList)(Object)(this.list.objectArray[index]));
            stringBuffer.append_(GROUP);
            stringBuffer.appendint(index);
            stringBuffer.append_(SPACE);
            stringBuffer.append_(TOTAL_LABEL);
            stringBuffer.appendint(groupList.size());
            stringBuffer.append_(SPACE);
        }
        this.logUtil.putF(JR.toString(stringBuffer), this, "log");
        }
    }
}

