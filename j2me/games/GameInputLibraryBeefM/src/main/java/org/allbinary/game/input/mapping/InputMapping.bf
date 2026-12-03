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

    public class InputMapping
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ABHashtable hashtable;
        public BasicArrayList mappedList;

        public void jfields_InputMapping()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.hashtable = StdUtil.getInstance().createHashtable();
            this.mappedList = new BasicArrayListD();
        }
    

        public this()
        {
            this.jfields_InputMapping();
        }
    

        public virtual int32 getTotalMapped()
        {
        return this.hashtable.size();
        }
    

        public virtual bool isDefaultNew()
        {
        return false;
        }
    

        public virtual InputToGameKeyMapping getDefault()
        {
        return InputToGameKeyMapping.getNullInstance();
        }
    

        public virtual void removeAll()
        {
        this.hashtable.clear();
        this.mappedList.clear();
        }
    

        public virtual void remove(Input input, Input mappedToInput)
        {
        StringMaker stringBuffer = new StringMaker();
        StringUtil stringUtil = StringUtil.getInstance();
        stringBuffer.append_(CommonLabels.getInstance().START_LABEL);
        stringBuffer.append_(stringUtil.toString(input));
        stringBuffer.append_(" == ");
        stringBuffer.append_(stringUtil.toString(mappedToInput));
        this.logUtil.putF(JR.toString(stringBuffer), this, "InputMapping::remove");
        BasicArrayList list = this.getMappedInput(input);
        if (list.contains(mappedToInput))
        {
            list.remove(mappedToInput);
            this.mappedList.remove(mappedToInput);
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_("Removed: ");
            stringBuffer.append_(stringUtil.toString(input));
            stringBuffer.append_(" == ");
            stringBuffer.append_(stringUtil.toString(mappedToInput));
            this.logUtil.putF(JR.toString(stringBuffer), this, "InputMapping::remove");
        }
        else
        {
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_("Not Deleted: ");
            stringBuffer.append_(stringUtil.toString(input));
            stringBuffer.append_(" == ");
            stringBuffer.append_(stringUtil.toString(mappedToInput));
            this.logUtil.putF(JR.toString(stringBuffer), this, "InputMapping::remove");
        }
        }
    

        public virtual void addMapping(InputToGameKeyMapping inputToGameKeyMapping)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual void add(Input input, Input mappedToInput)
        {
        BasicArrayList list = this.getMappedInput(input);
        if (!(list.contains(mappedToInput)))
        {
            list.add(mappedToInput);
            this.mappedList.add(mappedToInput);
        }
        }
    

        public virtual bool isMapped(Input input)
        {
        return this.mappedList.contains(input);
        }
    

        public virtual BasicArrayList getMappedInput(Input id)
        {
        Object mappingInputCanBeNullList = this.hashtable.get(id);
        if (mappingInputCanBeNullList == null)
        {
            BasicArrayList list = new BasicArrayListD();
            this.hashtable.put(id, list);
            return list;
        }
        return ((BasicArrayList)(Object)(mappingInputCanBeNullList));
        }
    

        public virtual ABHashtable getHashtable()
        {
        return this.hashtable;
        }
    }
}

