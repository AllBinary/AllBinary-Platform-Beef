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

    public class UniqueTokens
    {
        public BasicArrayList specialCharacters;

        public void jfields_UniqueTokens()
        {
            this.specialCharacters = new BasicArrayListD();
        }
    

        public this()
        {
            this.jfields_UniqueTokens();
        this.specialCharacters.add("!");
        this.specialCharacters.add("@");
        this.specialCharacters.add(CommonPhoneStrings.getInstance().POUND);
        this.specialCharacters.add("$");
        this.specialCharacters.add("%");
        this.specialCharacters.add("^");
        this.specialCharacters.add(CommonSeps.getInstance().AMPERSAND);
        this.specialCharacters.add(CommonPhoneStrings.getInstance().STAR);
        this.specialCharacters.add("(");
        this.specialCharacters.add(")");
        this.specialCharacters.add("-");
        this.specialCharacters.add("_");
        this.specialCharacters.add("+");
        this.specialCharacters.add("=");
        this.specialCharacters.add("\\");
        this.specialCharacters.add("|");
        this.specialCharacters.add(AbPathData.getInstance().EXTENSION_SEP);
        this.specialCharacters.add(",");
        this.specialCharacters.add("<");
        this.specialCharacters.add(">");
        this.specialCharacters.add("?");
        this.specialCharacters.add("/");
        this.specialCharacters.add("~");
        this.specialCharacters.add("`");
        }
    

        public virtual HashSet getWhithoutDashesAndSkipNumberOnlyTokens(BasicArrayList stringVector)
        {
        {
            HashSet hashSet = new HashSet();
            int32 index = 0;
            CommonSeps commonSeps = CommonSeps.getInstance();
            while (index < stringVector.size())
            {
                String keywords = ((String)(Object)(stringVector.get(index)));
                Tokenizer tokenizer = new Tokenizer(commonSeps.COMMA);
                BasicArrayList keywordVector = tokenizer.getTokensFromString(keywords, new BasicArrayListD());
                for (int32 forIndex = 0; forIndex < keywordVector.size(); forIndex++)
                {
                    String cleanString = ((String)(Object)(keywordVector.get(forIndex)));
                    cleanString = JString.trim(cleanString);
                    if (JString.indexOf(cleanString, ((char16)'-')) != (-1))
                    {
                        cleanString = new Replace("-", commonSeps.SPACE).all(cleanString);
                    }
                    hashSet.add(cleanString);
                    if (JString.indexOf(cleanString, ((char16)' ')) != (-1))
                    {
                        Tokenizer spaceTokenizer = new Tokenizer(commonSeps.SPACE);
                        BasicArrayList subKeywordVector = spaceTokenizer.getTokensFromString(cleanString, new BasicArrayListD());
                        for (int32 spaceIndex = 0; spaceIndex < subKeywordVector.size(); spaceIndex++)
                        {
                            String subCleanString = ((String)(Object)(subKeywordVector.get(spaceIndex)));
                            if ((!(this.isSpecialCharacter(subCleanString))) && (!(this.numberOnly(subCleanString))))
                            {
                                hashSet.add(subCleanString);
                            }
                        }
                    }
                }
                index++;
            }
            return hashSet;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public bool numberOnly(String subCleaningString)
        {
        {
            JInteger.parseInt(subCleaningString);
            return true;
        }
        if (JR.jcatching)
        {
            JNumberFormatException e = (JNumberFormatException)(JR.jcaught);
            return false;
        }
        }
    

        public bool isSpecialCharacter(String subCleaningString)
        {
        for (int32 index = 0; index < this.specialCharacters.size(); index++)
        {
            if (JString.compareTo(subCleaningString, ((String)(Object)(this.specialCharacters.get(index)))) == 0)
            {
                return true;
            }
        }
        return false;
        }
    }
}

