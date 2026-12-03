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

    public class KeylessBasicArrayListCache : IndexedBasicArrayListCache
    {
        public LogUtil logUtil;
        public BasicArrayListUtil basicArrayListUtil;

        public void jfields_KeylessBasicArrayListCache()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicArrayListUtil = BasicArrayListUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_KeylessBasicArrayListCache();
        }
    

        public virtual BasicArrayList get()
        {
        {
            if (this.index >= this.list.size())
            {
                this.addDefault();
            }
            BasicArrayList list = ((BasicArrayList)(Object)(this.getAt(this.index++)));
            return list;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET, e);
            return this.basicArrayListUtil.getImmutableInstance();
        }
        }
    

        public override void clear()
        {
        base.clear();
        BasicArrayList basicArrayList = null;
        for (int32 index = this.list.size() - 1; index >= 0; index--)
        {
            basicArrayList = (((BasicArrayList)(Object)(this.list.objectArray[index])));
            basicArrayList.clear();
        }
        }
    

        public override String log()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("S: ");
        stringBuffer.appendint(this.list.size());
        String S_LABEL = " s: ";
        BasicArrayList basicArrayList = null;
        for (int32 index = this.list.size() - 1; index >= 0; index--)
        {
            stringBuffer.append_(S_LABEL);
            basicArrayList = (((BasicArrayList)(Object)(this.list.objectArray[index])));
            stringBuffer.appendint(basicArrayList.size());
        }
        return JR.toString(stringBuffer);
        }
    }
}

