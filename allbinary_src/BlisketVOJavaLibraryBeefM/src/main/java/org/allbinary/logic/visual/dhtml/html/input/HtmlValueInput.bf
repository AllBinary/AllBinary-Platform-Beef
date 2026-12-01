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

    public class HtmlValueInput : HtmlInput
    {
        public String value;
        public String VALUE;

        public void jfields_HtmlValueInput()
        {
            this.VALUE = "VALUE";
        }
    

        public this(String before, String type, String name, String value, String after) : base(before, type, name, after)
        {
            this.jfields_HtmlValueInput();
        
        StringUtil stringUtil = StringUtil.getInstance();
        this.value = stringUtil.EMPTY_STRING;
        this.addAttribute(this.VALUE, value);
        }
    }
}

