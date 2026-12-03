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

    public class Replace
    {
        public LogUtil logUtil;
        public J2SEUtil j2seUtil;
        public String REPLACERS_;
        public String ALL;
        public String FOUND_KEY;
        public HashMap hashMap;

        public void jfields_Replace()
        {
            this.logUtil = LogUtil.getInstance();
            this.j2seUtil = J2SEUtil.getInstance();
            this.REPLACERS_ = "Replacers: ";
            this.ALL = "all";
            this.FOUND_KEY = "found key total: ";
        }
    

        public this(String key, String value)
        {
            this.jfields_Replace();
        this.hashMap = StdUtil.getInstance().createHashMap();
        this.hashMap.put(new String[] (key), new String[] (value));
        }
    

        public this(String[] keys, String[] values)
        {
            this.jfields_Replace();
        this.hashMap = StdUtil.getInstance().createHashMap();
        this.hashMap.put(keys, values);
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_Replace();
        this.hashMap = hashMap;
        }
    

        public virtual String all(String replace)
        {
        return this.upTo(replace, JInteger.MIN_VALUE);
        }
    

        public virtual String upTo(String replace, int32 total)
        {
            var replace = replace;
        StringMaker newStringBuffer = new StringMaker();
        int32 totalNumberOfReplaces = 0;
        String[] keys = null;
        String[] values = null;
        Object[] keyArray = this.j2seUtil.getHashMapAsArray(this.hashMap);
        int32 size = ((int32)keyArray.Count);
        for (int32 index2 = 0; index2 < size; index2++)
        {
            keys = ((String[])(Object)(keyArray[index2]));
            values = ((String[])(Object)(this.hashMap.get(keys)));
            int64 foundTotal = 0;
            int32 index = 0;
            String nextKey = null;
            int32 end = 0;
            String nextSecondKey = null;
            int32 begin2 = 0;
            while (index < JString.length(replace))
            {
                int32 begin = JString.indexOf(replace, keys[0], index);
                if (begin != (-1))
                {
                    foundTotal++;
                    if ((foundTotal % 100) == 0L)
                    {
                        JSystem.out_.println(JR.cat(JR.str(this.FOUND_KEY), JR.str(foundTotal)));
                    }
                    nextKey = keys[0];
                    end = begin + JString.length(nextKey);
                    newStringBuffer.delete_(0, newStringBuffer.length());
                    newStringBuffer.append_(JString.substring(replace, 0, begin));
                    newStringBuffer.append_(values[0]);
                    index = newStringBuffer.length();
                    newStringBuffer.append_(JString.substring(replace, end, JString.length(replace)));
                    replace = JR.toString(newStringBuffer);
                    if (((int32)keys.Count) > 1)
                    {
                        nextSecondKey = keys[1];
                        begin2 = JString.indexOf(replace, nextSecondKey, index);
                        if (begin2 != (-1))
                        {
                            int32 end2 = begin2 + JString.length(nextSecondKey);
                            newStringBuffer.delete_(0, newStringBuffer.length());
                            newStringBuffer.append_(JString.substring(replace, 0, begin2));
                            newStringBuffer.append_(values[1]);
                            index = newStringBuffer.length();
                            newStringBuffer.append_(JString.substring(replace, end2, JString.length(replace)));
                            replace = JR.toString(newStringBuffer);
                        }
                    }
                    totalNumberOfReplaces++;
                    if ((total != JInteger.MIN_VALUE) && (totalNumberOfReplaces >= total))
                    {
                        break;
                    }
                }
                else
                {
                    break;
                }
            }
        }
        if (totalNumberOfReplaces > 0)
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().REPLACE))
            {
                this.logUtil.putF(JR.cat("Total Number Of Replaces: ", JR.str(totalNumberOfReplaces)), this, this.ALL);
            }
        }
        return replace;
        }
    

        public virtual String line(String replace)
        {
            var replace = replace;
        StringMaker newStringBuffer = new StringMaker();
        int32 totalNumberOfReplaces = 0;
        String key = null;
        String value = null;
        Object[] keyArray = this.j2seUtil.getHashMapAsArray(this.hashMap);
        int32 size = ((int32)keyArray.Count);
        for (int32 index2 = 0; index2 < size; index2++)
        {
            key = ((String)(Object)(keyArray[index2]));
            value = ((String)(Object)(this.hashMap.get(key)));
            int32 index = 0;
            while (index < JString.length(replace))
            {
                newStringBuffer.delete_(0, newStringBuffer.length());
                int32 begin = JString.indexOf(replace, key, index);
                if (begin != (-1))
                {
                    JSystem.out_.println(this.FOUND_KEY);
                    int32 end = JString.indexOf(replace, ((char16)'\n'), begin + JString.length(key)) + 1;
                    if (end >= 0)
                    {
                        newStringBuffer.append_(JString.substring(replace, 0, begin));
                        index = newStringBuffer.length();
                        newStringBuffer.append_(JString.substring(replace, end, JString.length(replace)));
                        replace = JR.toString(newStringBuffer);
                        totalNumberOfReplaces++;
                    }
                }
                else
                {
                    break;
                }
            }
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().REPLACE))
        {
            this.logUtil.putF(JR.cat("Total Number Of Replaces: ", JR.str(totalNumberOfReplaces)), this, this.ALL);
        }
        return replace;
        }
    

        public static void main(String[] args)
        {
        {
            StringUtil stringUtil = StringUtil.getInstance();
            AppUrlGlobals appUrlGlobals = new AppUrlGlobals();
            appUrlGlobals.setWebappPath("G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools");
            URLGLOBALS.init(appUrlGlobals);
            String testString = "\"super gun\" big tank \"goodgunriflegun";
            Replace replace = new Replace("gun", "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz");
            JSystem.out_.println(JR.cat("Old String: ", JR.str(testString)));
            testString = replace.all(testString);
            JSystem.out_.println(JR.cat("New String: ", JR.str(testString)));
            Replace replaceCat = new Replace("abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz", stringUtil.EMPTY_STRING);
            testString = replaceCat.all(testString);
            JSystem.out_.println(JR.cat("New String: ", JR.str(testString)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
        }
        }
    }
}

