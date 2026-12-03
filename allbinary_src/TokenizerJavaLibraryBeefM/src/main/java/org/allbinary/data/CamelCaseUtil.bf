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

    public class CamelCaseUtil
    {
        public CommonSeps commonSeps;
        public static CamelCaseUtil instance;

        static this()
        {
            CamelCaseUtil.instance = new CamelCaseUtil();
        }

        public this()
        {
            this.jfields_CamelCaseUtil();
        }

        public void jfields_CamelCaseUtil()
        {
            this.commonSeps = CommonSeps.getInstance();
        }
    

        public static CamelCaseUtil getInstance()
        {
        return CamelCaseUtil.instance;
        }
    

        public virtual String getAsCamelCase(String string_, StringMaker stringBuilder)
        {
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        stringBuilder.delete_(0, stringBuilder.length());
        BasicArrayList list = new BasicArrayListD();
        Tokenizer tokenizer = new Tokenizer(this.commonSeps.UNDERSCORE);
        tokenizer.getTokensFromString(string_, list);
        int32 size = list.size();
        String word = null;
        for (int32 i = 0; i < size; i++)
        {
            word = ((String)(Object)(list.get(i)));
            word = ((stringValidationUtil.isEmpty(word)) ? (word) : (JR.toString(new StringMaker().appendchar(JCharacter.toUpperCase(JString.charAt(word, 0))).append_(JString.toLowerCase(JString.substring(word, 1))))));
            stringBuilder.append_(word);
        }
        return JR.toString(stringBuilder);
        }
    }
}

