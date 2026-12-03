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

    public class HtmlRow : HtmlTag
    {
        public String END;
        public String START;
        public String ENDTAG;
        public int32 numberOfColumns;
        public String before;
        public String after;
        public BasicArrayList htmlCellsVector;

        public void jfields_HtmlRow()
        {
            this.END = ">";
            this.START = "<tr ";
            this.ENDTAG = "</tr>";
            this.numberOfColumns = 0;
        }
    

        public this(String before, String after)
        {
            this.jfields_HtmlRow();
        this.before = JString.newString(before);
        this.after = JString.newString(after);
        this.htmlCellsVector = new BasicArrayListD();
        }
    

        public virtual void addCell(HtmlCell htmlCell)
        {
        this.htmlCellsVector.add(htmlCell);
        this.numberOfColumns++;
        }
    

        public virtual int32 getNumberOfColumns()
        {
        return this.numberOfColumns;
        }
    

        public override String toString()
        {
        StringUtil stringUtil = StringUtil.getInstance();
        String result = stringUtil.EMPTY_STRING;
        Object[] attributeKeys = this.otherAttributes.keySet().toArray();
        int32 attributeSize = ((int32)attributeKeys.Count);
        int32 cellSize = this.htmlCellsVector.size();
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
        for (int32 i = 0; i < cellSize; i++)
        {
            result = JR.cat(JR.str(result), JR.str(JR.toString(this.htmlCellsVector.get(i))));
            result = JR.cat(JR.str(result), " ");
        }
        result = JR.cat(JR.str(result), JR.str(this.ENDTAG));
        result = JR.cat(JR.str(result), JR.str(this.after));
        return result;
        }
    }
}

