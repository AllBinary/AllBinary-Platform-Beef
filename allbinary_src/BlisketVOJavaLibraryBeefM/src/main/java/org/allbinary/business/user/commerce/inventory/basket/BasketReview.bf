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

    public class BasketReview
    {
        public BasicArrayList items;

        public void jfields_BasketReview()
        {
            this.items = new BasicArrayListD();
        }
    

        public this()
        {
            this.jfields_BasketReview();
        }
    

        public virtual Object isValid()
        {
        return true;
        }
    

        public virtual void addItem(Item item)
        {
        this.items.add(item);
        }
    

        public virtual BasicArrayList getItems()
        {
        return this.items;
        }
    

        public virtual void removeItem(String id)
        {
        Object[] itemArray = this.items.toArray();
        int32 size = ((int32)itemArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            Item item = ((Item)(Object)(itemArray[index]));
            if (JString.compareTo(item.getId(), id) == 0)
            {
                this.items.remove(item);
            }
        }
        }
    

        public virtual void adjustItem(String id, String num)
        {
        Object[] itemArray = this.items.toArray();
        int32 size = ((int32)itemArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            Item item = ((Item)(Object)(itemArray[index]));
            if (JString.compareTo(item.getId(), id) == 0)
            {
                item.setNumber(num);
            }
        }
        }
    

        public virtual String getTotalWeight()
        {
        float weightFloat = 0;
        Object[] itemArray = this.items.toArray();
        int32 size = ((int32)itemArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            Item item = ((Item)(Object)(itemArray[index]));
            weightFloat += JR.floatValue(JR.boxFloat(item.getWeight()));
        }
        return JR.toString(JR.boxFloat(weightFloat));
        }
    

        public virtual Object getNumberOfItems()
        {
        return JR.boxInteger(this.items.size());
        }
    

        public virtual Set getIds()
        {
        HashSet idSet = new HashSet();
        Object[] itemArray = this.items.toArray();
        int32 size = ((int32)itemArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            Item item = ((Item)(Object)(itemArray[index]));
            idSet.add(item.getId());
        }
        return ((Set)(Object)(idSet));
        }
    

        public virtual Object getNumberOf(String id)
        {
        Object[] itemArray = this.items.toArray();
        int32 size = ((int32)itemArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            Item item = ((Item)(Object)(itemArray[index]));
            if (JString.compareTo(item.getId(), id) == 0)
            {
                return JR.boxInteger(item.getNumber());
            }
        }
        return JR.boxInteger(0);
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = document.createElement(BasketData.BASKET);
        Object[] itemArray = this.items.toArray();
        int32 size = ((int32)itemArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            Item item = ((Item)(Object)(itemArray[index]));
            node.appendChild(new ItemView(item, new BasicArrayListD()).toXmlNode(document));
        }
        return node;
        }
    }
}

