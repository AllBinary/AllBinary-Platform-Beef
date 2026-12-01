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

    public class HtmlForm
    {
        public String FORMBEGIN;
        public String END;
        public String FORMEND;
        public String ACTION;
        public String GET;
        public String POST;
        public String[] METHODS;
        public String METHOD;
        public String method;
        public String action;
        public BasicArrayList inputs;

        public void jfields_HtmlForm()
        {
            this.FORMBEGIN = "<form ";
            this.END = ">";
            this.FORMEND = "</form>";
            this.ACTION = "ACTION=\"";
            this.GET = "GET\"";
            this.POST = "POST\"";
            this.METHODS = new String[] (this.GET, this.POST);
            this.METHOD = "METHOD=\"";
        }
    

        public this(String action)
        {
            this.jfields_HtmlForm();
        this.action = action;
        this.inputs = new BasicArrayListD();
        }
    

        public virtual void setPost()
        {
        this.method = this.POST;
        }
    

        public virtual void setGet()
        {
        this.method = this.GET;
        }
    

        public virtual void addInput(HtmlInput htmlInput)
        {
        this.inputs.add(htmlInput);
        }
    

        public virtual void addTable(HtmlTable htmlTable)
        {
        this.inputs.add(htmlTable);
        }
    

        public override String toString()
        {
        StringUtil stringUtil = StringUtil.getInstance();
        String result = stringUtil.EMPTY_STRING;
        Object[] inputArray = this.inputs.toArray();
        int32 inputSize = ((int32)inputArray.Count);
        result = this.FORMBEGIN;
        result = JR.cat(JR.str(result), JR.str(this.METHOD));
        result = JR.cat(JR.str(result), JR.str(this.method));
        result = JR.cat(JR.str(result), "\" ");
        result = JR.cat(JR.str(result), JR.str(this.ACTION));
        result = JR.cat(JR.str(result), JR.str(this.action));
        result = JR.cat(JR.str(result), "\" ");
        result = JR.cat(JR.str(result), JR.str(this.END));
        for (int32 i = 0; i < inputSize; i++)
        {
            result = JR.cat(JR.str(result), JR.str(JR.toString(inputArray[i])));
            result = JR.cat(JR.str(result), " ");
        }
        result = JR.cat(JR.str(result), JR.str(this.FORMEND));
        return result;
        }
    }
}

