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

    public class Tokenizer
    {
        public String sep;
        public String endSep;

        public void jfields_Tokenizer()
        {
            this.endSep = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this(String sep)
        {
            this.jfields_Tokenizer();
        if (TsUtil.getInstance().compareTo(sep, StringUtil.getInstance().EMPTY_STRING) == 0)
        {
            { JR.Throw(new JException("Sep provided is not valid")); return; }
        }
        this.sep = sep;
        }
    

        public virtual void setSep(String sep)
        {
        this.sep = sep;
        }
    

        public virtual void setEndSep(String endSep)
        {
        this.endSep = endSep;
        }
    

        public virtual BasicArrayList getInsideSep(String string_)
        {
        BasicArrayList tokenList = new BasicArrayListD();
        int32 index = 0;
        int32 size = JString.length(string_);
        while (index < size)
        {
            index = JString.indexOf(string_, this.sep, index);
            if (index != (-1))
            {
                int32 end = JString.indexOf(string_, this.endSep, index + JString.length(this.sep));
                if (end != (-1))
                {
                    tokenList.add(JString.substring(string_, index + JString.length(this.sep), end - (JString.length(this.endSep) - 1)));
                    index = end + JString.length(this.endSep);
                }
                else
                {
                }
            }
            else
            {
                break;
            }
        }
        return tokenList;
        }
    

        public virtual BasicArrayList getTokensFromString(String string_, BasicArrayList tokenVector)
        {
        int32 index = 0;
        int32 end = 0;
        while (index < JString.length(string_))
        {
            end = JString.indexOf(string_, this.sep, index);
            if (end != (-1))
            {
                tokenVector.add(JString.substring(string_, index, end));
                index = end + JString.length(this.sep);
            }
            else
            {
                tokenVector.add(JString.substring(string_, index, JString.length(string_)));
                break;
            }
        }
        return tokenVector;
        }
    

        public virtual ABHashtable getTokens(BasicArrayList stringVector)
        {
        ABHashtable tokenHashtable = StdUtil.getInstance().createHashtable();
        String string_ = StringUtil.getInstance().EMPTY_STRING;
        int32 end = 0;
        int32 size = stringVector.size();
        for (int32 index = 0; index < size; index++)
        {
            string_ = ((String)(Object)(stringVector.objectArray[index]));
            end = JString.indexOf(string_, this.sep);
            if (end >= 0)
            {
                tokenHashtable.put(JString.substring(string_, 0, end), JString.substring(string_, end + 1, JString.length(string_)));
            }
        }
        return tokenHashtable;
        }
    }
}

