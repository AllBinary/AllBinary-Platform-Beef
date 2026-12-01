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

    public class FormTypeFactory
    {
        public String UNK;
        public FormType NULL_FORM_TYPE;
        public FormType TEMP_HORIZONTAL_FORM;
        public FormType HORIZONTAL_FORM;
        public FormType VERTICAL_CENTER_FORM;
        public static FormTypeFactory instance;

        static this()
        {
            FormTypeFactory.instance = new FormTypeFactory();
        }

        public this()
        {
            this.jfields_FormTypeFactory();
        }

        public void jfields_FormTypeFactory()
        {
            this.UNK = "Unknown FormType";
            this.NULL_FORM_TYPE = new FormType(StringUtil.getInstance().NULL_STRING);
            this.TEMP_HORIZONTAL_FORM = new FormType("TempHorizontal");
            this.HORIZONTAL_FORM = new FormType("Horizontal");
            this.VERTICAL_CENTER_FORM = new FormType("Vertical");
        }
    

        public static FormTypeFactory getInstance()
        {
        return FormTypeFactory.instance;
        }
    

        public virtual FormType getFormType()
        {
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        FormType formType = null;
        if (displayInfo.isPortrait())
        {
            formType = this.VERTICAL_CENTER_FORM;
        }
        else
        {
            formType = this.HORIZONTAL_FORM;
        }
        return formType;
        }
    }
}

