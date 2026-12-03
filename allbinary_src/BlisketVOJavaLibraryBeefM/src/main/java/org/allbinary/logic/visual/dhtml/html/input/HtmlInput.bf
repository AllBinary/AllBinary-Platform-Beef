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

    public class HtmlInput : HtmlTag
    {
        public String END;
        public String STARTINPUT;
        public String ENDINPUT;
        public String TYPE;
        public String NAME;
        public String before;
        public String type;
        public String name;
        public String after;

        public void jfields_HtmlInput()
        {
            this.END = ">";
            this.STARTINPUT = "<INPUT ";
            this.ENDINPUT = "</INPUT>";
            this.TYPE = "TYPE=\"";
            this.NAME = "NAME=\"";
        }
    

        public this(String before, String type, String name, String after)
        {
            this.jfields_HtmlInput();
        this.before = before;
        this.type = type;
        this.name = name;
        this.after = after;
        }
    

        public override String toString()
        {
        StringUtil stringUtil = StringUtil.getInstance();
        String result = stringUtil.EMPTY_STRING;
        Object[] attributeKeys = this.otherAttributes.keySet().toArray();
        int32 attributeSize = ((int32)attributeKeys.Count);
        result = this.before;
        result = JR.cat(JR.str(result), JR.str(this.STARTINPUT));
        result = JR.cat(JR.str(result), JR.str(this.TYPE));
        result = JR.cat(JR.str(result), JR.str(this.type));
        result = JR.cat(JR.str(result), "\" ");
        result = JR.cat(JR.str(result), JR.str(this.NAME));
        result = JR.cat(JR.str(result), JR.str(this.name));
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
        result = JR.cat(JR.str(result), JR.str(this.END));
        result = JR.cat(JR.str(result), JR.str(this.ENDINPUT));
        result = JR.cat(JR.str(result), JR.str(this.after));
        return result;
        }
    }
}

