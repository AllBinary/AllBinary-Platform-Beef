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

    public class HtmlSelect : HtmlTag
    {
        public String END;
        public String STARTSELECT;
        public String ENDSELECT;
        public String SIZE;
        public String NAME;
        public String STARTOPTION;
        public String SELETED;
        public String ENDOPTION;
        public String before;
        public String name;
        public String after;
        public String size;
        public String selected;
        public BasicArrayList options;
        public String multiple;
        public bool isMultipleSelect;

        public void jfields_HtmlSelect()
        {
            this.END = ">";
            this.STARTSELECT = "<SELECT ";
            this.ENDSELECT = "</SELECT>";
            this.SIZE = "SIZE=\"";
            this.NAME = "NAME=\"";
            this.STARTOPTION = "<OPTION";
            this.SELETED = "SELECTED";
            this.ENDOPTION = "</OPTION>";
            this.multiple = "multiple";
            this.isMultipleSelect = false;
        }
    

        public this(String before, String size, String name, String after)
        {
            this.jfields_HtmlSelect();
        this.before = before;
        this.size = size;
        this.name = name;
        this.after = after;
        this.options = new BasicArrayListD();
        }
    

        public virtual void addOption(String key)
        {
        this.options.add(key);
        }
    

        public virtual void addOptions(String fileName)
        {
        {
            LineReader lineReader = new LineReader(fileName);
            while (lineReader.hasNext())
            {
                String option = lineReader.next();
                this.addOption(option);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.addOption("Error");
        }
        }
    

        public virtual void setSelected(String selected)
        {
        this.selected = selected;
        }
    

        public virtual bool isMultiple()
        {
        return this.isMultipleSelect;
        }
    

        public virtual void setMultiple(bool value)
        {
        this.isMultipleSelect = value;
        }
    

        public String getOptions()
        {
        StringUtil stringUtil = StringUtil.getInstance();
        String result = stringUtil.EMPTY_STRING;
        Object[] optionsArray = this.options.toArray();
        int32 optionsSize = ((int32)optionsArray.Count);
        for (int32 i = 0; i < optionsSize; i++)
        {
            String value = ((String)(Object)(optionsArray[i]));
            if ((value != null) && (JString.compareTo(value, stringUtil.EMPTY_STRING) != 0))
            {
                result = JR.cat(JR.str(result), JR.str(this.STARTOPTION));
                result = JR.cat(JR.str(result), JR.str(this.END));
                result = JR.cat(JR.str(result), JR.str(value));
                result = JR.cat(JR.str(result), JR.str(this.ENDOPTION));
            }
        }
        return result;
        }
    

        public override String toString()
        {
        StringUtil stringUtil = StringUtil.getInstance();
        String result = stringUtil.EMPTY_STRING;
        Object[] attributeKeys = this.otherAttributes.keySet().toArray();
        int32 attributeSize = ((int32)attributeKeys.Count);
        result = this.before;
        result = JR.cat(JR.str(result), JR.str(this.STARTSELECT));
        result = JR.cat(JR.str(result), JR.str(this.NAME));
        result = JR.cat(JR.str(result), JR.str(this.name));
        result = JR.cat(JR.str(result), "\" ");
        result = JR.cat(JR.str(result), JR.str(this.SIZE));
        result = JR.cat(JR.str(result), JR.str(this.size));
        result = JR.cat(JR.str(result), "\" ");
        for (int32 i = 0; i < attributeSize; i++)
        {
            String key = ((String)(Object)(attributeKeys[i]));
            String value = ((String)(Object)(this.otherAttributes.get(key)));
            if ((value != null) && (JString.compareTo(value, stringUtil.EMPTY_STRING) != 0))
            {
                result = JR.cat(JR.str(result), JR.str(key));
                result = JR.cat(JR.str(result), "=\"");
                result = JR.cat(JR.str(result), JR.str(value));
                result = JR.cat(JR.str(result), "\" ");
            }
        }
        if (this.isMultiple())
        {
            result = JR.cat(JR.str(result), JR.str(JR.cat(JR.cat(" ", JR.str(this.multiple)), " ")));
        }
        result = JR.cat(JR.str(result), JR.str(this.END));
        result = JR.cat(JR.str(result), JR.str(this.getOptions()));
        result = JR.cat(JR.str(result), JR.str(this.ENDSELECT));
        result = JR.cat(JR.str(result), JR.str(this.after));
        return result;
        }
    }
}

