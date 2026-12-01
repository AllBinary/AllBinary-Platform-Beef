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

    public class JListSwingWorker : SwingWorker
    {
        public JList jList;
        public ListModel listModel;
    

        public this(JList jList, ListModel listModel)
        {
        this.setJList(jList);
        this.setListModel(listModel);
        }
    

        public virtual Object doInBackground()
        {
        return null;
        }
    

        public virtual void done()
        {
        this.getJList().setModel(this.getListModel());
        }
    

        public JList getJList()
        {
        return this.jList;
        }
    

        public void setJList(JList jList)
        {
        this.jList = jList;
        }
    

        public ListModel getListModel()
        {
        return this.listModel;
        }
    

        public void setListModel(ListModel listModel)
        {
        this.listModel = listModel;
        }
    }
}

