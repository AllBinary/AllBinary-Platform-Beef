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

    public class HtmlTable : HtmlTag
    {
        public String END;
        public String START;
        public String ENDTAG;
        public String CLASS;
        public String DIRECTION;
        public String ID;
        public String LANG;
        public String UNITS;
        public String BORDER;
        public String CELLPADDING;
        public String CELLSPACING;
        public String COLS;
        public String FLOAT;
        public String FRAME;
        public String RULES;
        public String STYLE;
        public String BORDERCOLLAPSE;
        public int32 numberOfColumns;
        public String before;
        public String border;
        public String cellpadding;
        public String cellspacing;
        public String style;
        public String name;
        public String after;
        public BasicArrayList htmlRowsVector;

        public void jfields_HtmlTable()
        {
            this.END = ">";
            this.START = "<table ";
            this.ENDTAG = "</table>";
            this.CLASS = "class";
            this.DIRECTION = "dir";
            this.ID = "id";
            this.LANG = "lang";
            this.UNITS = "units";
            this.BORDER = "border";
            this.CELLPADDING = "cellpadding";
            this.CELLSPACING = "cellspacing";
            this.COLS = "cols";
            this.FLOAT = "float";
            this.FRAME = "frame";
            this.RULES = "rules";
            this.STYLE = "style";
            this.BORDERCOLLAPSE = "border-collapse: collapse";
            this.numberOfColumns = 0;
        }
    

        public this(String before, String cellpadding, String cellspacing, String after)
        {
            this.jfields_HtmlTable();
        this.before = before;
        this.cellpadding = cellpadding;
        this.cellspacing = cellspacing;
        this.after = after;
        this.htmlRowsVector = new BasicArrayListD();
        this.addAttribute(this.BORDER, CommonPhoneStrings.getInstance().ZERO);
        this.addAttribute(this.CELLPADDING, this.cellpadding);
        this.addAttribute(this.CELLSPACING, this.cellspacing);
        this.addAttribute(this.STYLE, this.BORDERCOLLAPSE);
        }
    

        public virtual void addRow(HtmlRow htmlRow)
        {
        if (this.numberOfColumns < htmlRow.getNumberOfColumns())
        {
            this.numberOfColumns = htmlRow.getNumberOfColumns();
        }
        this.htmlRowsVector.add(htmlRow);
        }
    

        public override String toString()
        {
        StringUtil stringUtil = StringUtil.getInstance();
        String result = stringUtil.EMPTY_STRING;
        Object[] attributeKeys = this.otherAttributes.keySet().toArray();
        result = this.before;
        result = JR.cat(JR.str(result), JR.str(this.START));
        result = JR.cat(JR.str(result), " ");
        for (int32 i = 0; i < ((int32)attributeKeys.Count); i++)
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
        int32 size = this.htmlRowsVector.size();
        for (int32 i = 0; i < size; i++)
        {
            result = JR.cat(JR.str(result), JR.str(JR.toString(this.htmlRowsVector.get(i))));
            result = JR.cat(JR.str(result), " ");
        }
        result = JR.cat(JR.str(result), JR.str(this.ENDTAG));
        result = JR.cat(JR.str(result), JR.str(this.after));
        return result;
        }
    }
}

