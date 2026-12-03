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

    public class HtmlCell : HtmlTag
    {
        public String END;
        public String START;
        public String ENDTAG;
        public String HEIGHT;
        public String WIDTH;
        public String height;
        public String width;
        public String before;
        public String body;
        public String after;

        public void jfields_HtmlCell()
        {
            this.END = ">";
            this.START = "<td ";
            this.ENDTAG = "</td>";
            this.HEIGHT = "height";
            this.WIDTH = "width";
        }
    

        public this(String before, String width, String height, String after)
        {
            this.jfields_HtmlCell();
        this.before = JString.newString(before);
        this.after = JString.newString(after);
        this.height = JString.newString(height);
        this.width = JString.newString(width);
        this.addAttribute(this.HEIGHT, this.height);
        this.addAttribute(this.WIDTH, this.width);
        }
    

        public virtual void addText(String body)
        {
        this.body = body;
        }
    

        public override String toString()
        {
        StringUtil stringUtil = StringUtil.getInstance();
        String result = stringUtil.EMPTY_STRING;
        Object[] attributeKeys = this.otherAttributes.keySet().toArray();
        int32 attributeSize = ((int32)attributeKeys.Count);
        result = this.before;
        result = JR.cat(JR.str(result), JR.str(this.START));
        result = JR.cat(JR.str(result), " ");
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
        result = JR.cat(JR.str(result), JR.str(this.body));
        result = JR.cat(JR.str(result), JR.str(this.ENDTAG));
        result = JR.cat(JR.str(result), JR.str(this.after));
        return result;
        }
    }
}

