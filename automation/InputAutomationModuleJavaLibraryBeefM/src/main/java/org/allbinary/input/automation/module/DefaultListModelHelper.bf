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

    public class DefaultListModelHelper
    {
        public DefaultListModel defaultListModel;
        public BasicArrayList vector;
    

        public this()
        {
        this.vector = new BasicArrayListD();
        this.defaultListModel = new DefaultListModel();
        }
    

        public virtual void initDefaultModelList()
        {
        this.defaultListModel = new DefaultListModel();
        int32 size = this.vector.size();
        for (int32 index = 0; index < size; index++)
        {
            String moduleName = ((String)(Object)(this.vector.get(index)));
            this.defaultListModel.addElement(moduleName);
        }
        }
    

        public virtual ListModel getListModel()
        {
        return ((ListModel)(Object)(this.defaultListModel));
        }
    

        public virtual void add(String string_)
        {
        this.vector.add(string_);
        }
    

        public virtual void remove(String string_)
        {
        this.vector.remove(string_);
        }
    }
}

