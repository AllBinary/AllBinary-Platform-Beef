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

    public class HtmlLengthInput : HtmlValueInput
    {
        public String MAXLENGTH;
        public String SIZE;
        public String length;
        public String size;

        public void jfields_HtmlLengthInput()
        {
            this.MAXLENGTH = "MAXLENGTH";
            this.SIZE = "SIZE";
        }
    

        public this(String before, String type, String name, String value, String after) : base(before, type, name, value, after)
        {
            this.jfields_HtmlLengthInput();
        
        }
    

        public virtual void setMaxLength(Object length)
        {
        ((int32)this.Count) = JString.newString(JR.toString(length));
        this.addAttribute(this.MAXLENGTH, ((int32)this.Count));
        }
    

        public virtual void setSize(Object size)
        {
        this.size = JString.newString(JR.toString(size));
        this.addAttribute(this.MAXLENGTH, this.size);
        }
    }
}

