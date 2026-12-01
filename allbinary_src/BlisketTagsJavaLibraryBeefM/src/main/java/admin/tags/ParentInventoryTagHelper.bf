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

    public class ParentInventoryTagHelper
    {
        public static ParentInventoryTagHelper instance;

        static this()
        {
            ParentInventoryTagHelper.instance = new ParentInventoryTagHelper();
        }

        public this()
        {
        }
    

        public static ParentInventoryTagHelper getInstance()
        {
        return ParentInventoryTagHelper.instance;
        }
    

        public virtual void isValid(Object tagClass, Tag parentTag)
        {
        if (parentTag == null)
        {
            { JR.Throw(new JException("Must have parent tag.")); return; }
        }
        else if (!(((parentTag is HelperTag))))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Must have at least a ");
            stringBuffer.append_("tags.HelperTag");
            stringBuffer.append_(" as parent");
            stringBuffer.append_("and not: ");
            stringBuffer.append_(JR.getClass(parentTag));
            { JR.Throw(new JException(JR.toString(stringBuffer))); return; }
        }
        }
    }
}

