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

    public class NumberTextFieldItemValidator : ValidatorBase
    {
        public ABTextFieldItem textFieldItem;
        public int32 min;
        public int32 max;
        public int32 maxChars;
    

        public this(ABTextFieldItem textFieldItem, int32 maxChars, int32 min, int32 max)
        {
        this.textFieldItem = textFieldItem;
        this.min = min;
        this.max = max;
        this.maxChars = maxChars;
        }
    

        public virtual Object isNumberValid(Object value)
        {
        return BooleanFactory.getInstance().TRUE;
        }
    

        public virtual BasicArrayList toNumberVector(Object value)
        {
        return new BasicArrayListD();
        }
    

        public override Object isValid()
        {
        Object result = BooleanFactory.getInstance().TRUE;
        String string_ = this.textFieldItem.getString();
        int32 textLength = JString.length(string_);
        if ((textLength > 0) && (textLength < this.maxChars))
        {
            {
                JInteger.parseInt(this.textFieldItem.getString());
            }
            if (JR.jcatching)
            {
                JNumberFormatException e = (JNumberFormatException)(JR.jcaught);
                result = BooleanFactory.getInstance().FALSE;
            }
        }
        else
        {
            if (textLength < 1)
            {
                result = BooleanFactory.getInstance().FALSE;
            }
            else if (textLength > this.maxChars)
            {
                result = BooleanFactory.getInstance().FALSE;
            }
        }
        return result;
        }
    

        public override BasicArrayList toList()
        {
        BasicArrayList list = new BasicArrayListD();
        String string_ = this.textFieldItem.getString();
        int32 textLength = JString.length(string_);
        String label = this.textFieldItem.getLabel();
        String name = JString.substring(label, 0, JString.length(label) - 2);
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        StringMaker stringMaker = new StringMaker();
        if ((textLength > 0) && (textLength < this.maxChars))
        {
            {
                Object number = smallIntegerSingletonFactory.createInstance(JInteger.parseInt(this.textFieldItem.getString()));
                if (JR.intValue(number) > this.min)
                {
                    stringMaker.delete_(0, stringMaker.length());
                    list.add(JR.toString(stringMaker.append_(name).append_(" is to small")));
                }
                else if (JR.intValue(number) > this.max)
                {
                    stringMaker.delete_(0, stringMaker.length());
                    list.add(JR.toString(stringMaker.append_(name).append_(" is to large")));
                }
            }
            if (JR.jcatching)
            {
                JNumberFormatException e = (JNumberFormatException)(JR.jcaught);
                stringMaker.delete_(0, stringMaker.length());
                list.add(JR.toString(stringMaker.append_(name).append_(" is not a number")));
            }
        }
        else
        {
            if (textLength < 1)
            {
                stringMaker.delete_(0, stringMaker.length());
                list.add(JR.toString(stringMaker.append_(name).append_(" is to short")));
            }
            else if (textLength > this.maxChars)
            {
                stringMaker.delete_(0, stringMaker.length());
                list.add(JR.toString(stringMaker.append_(name).append_(" is to long")));
            }
        }
        return list;
        }
    }
}

