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

    public class TextFieldItemValidator : ValidatorBase
    {
        public ABTextFieldItem textFieldItem;
        public int32 min;
        public int32 max;
        public bool allowOnEmpty;
    

        public this(ABTextFieldItem textFieldItem, int32 min, int32 max, bool allowOnEmpty)
        {
        this.textFieldItem = textFieldItem;
        this.min = min;
        this.max = max;
        this.allowOnEmpty = allowOnEmpty;
        }
    

        public override Object isValid()
        {
        BooleanFactory booleanFactory = BooleanFactory.getInstance();
        Object result = booleanFactory.TRUE;
        String string_ = this.textFieldItem.getString();
        int32 textLength = JString.length(string_);
        if (((textLength == 0) && this.allowOnEmpty) || ((textLength > this.min) && (textLength < this.max)))
        {
        }
        else
        {
            if (textLength < this.min)
            {
                result = booleanFactory.FALSE;
            }
            else if (textLength > this.max)
            {
                result = booleanFactory.FALSE;
            }
        }
        return result;
        }
    

        public override BasicArrayList toList()
        {
        BasicArrayList list = new BasicArrayListD();
        String string_ = this.textFieldItem.getString();
        int32 textLength = JString.length(string_);
        if ((textLength > this.min) && (textLength < this.max))
        {
        }
        else
        {
            String label = this.textFieldItem.getLabel();
            String name = JString.substring(label, 0, JString.length(label) - 2);
            if (textLength < this.min)
            {
                list.add(JR.toString(new StringMaker().append_(name).append_(" is to short")));
            }
            else if (textLength > this.max)
            {
                list.add(JR.toString(new StringMaker().append_(name).append_(" is to long")));
            }
        }
        return list;
        }
    }
}

