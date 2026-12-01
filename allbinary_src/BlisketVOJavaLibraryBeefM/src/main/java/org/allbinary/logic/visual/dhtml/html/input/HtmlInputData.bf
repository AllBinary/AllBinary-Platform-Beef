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

    public class HtmlInputData
    {
        public String TEXT;
        public String RADIO;
        public String CHECKBOX;
        public String HIDDEN;
        public String IMAGE;
        public String PASSWORD;
        public String RESET;
        public String SUBMIT;
        public String[] TYPES;
        public static HtmlInputData instance;

        static this()
        {
            HtmlInputData.instance = new HtmlInputData();
        }

        public this()
        {
            this.jfields_HtmlInputData();
        }

        public void jfields_HtmlInputData()
        {
            this.TEXT = "text";
            this.RADIO = "radio";
            this.CHECKBOX = "checkbox";
            this.HIDDEN = "hidden";
            this.IMAGE = "image";
            this.PASSWORD = "password";
            this.RESET = "reset";
            this.SUBMIT = "submit";
            this.TYPES = new String[] (this.TEXT, this.RADIO, this.CHECKBOX, this.HIDDEN, this.IMAGE, this.PASSWORD, this.RADIO, this.RESET, this.SUBMIT);
        }
    

        public static HtmlInputData getInstance()
        {
        return HtmlInputData.instance;
        }
    }
}

