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

    public class HtmlRadioInput : HtmlValueInput
    {
        public String CHECKED;

        public void jfields_HtmlRadioInput()
        {
            this.CHECKED = "checked";
        }
    

        public this(String before, String name, String value, String after) : base(before, HtmlInputData.getInstance().RADIO, name, value, after)
        {
            this.jfields_HtmlRadioInput();
        
        }
    

        public virtual void setSelected()
        {
        base.addAttribute(this.CHECKED, BooleanFactory.getInstance().TRUE_STRING);
        }
    }
}

