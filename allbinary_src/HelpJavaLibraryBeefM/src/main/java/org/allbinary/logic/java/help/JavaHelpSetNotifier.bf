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

    public class JavaHelpSetNotifier
    {
        public static BasicArrayList vector;

        static this()
        {
            JavaHelpSetNotifier.vector = new BasicArrayListD();
        }
    

        public this()
        {
        }
    

        public static BasicArrayList get()
        {
        return JavaHelpSetNotifier.vector;
        }
    

        public static bool isNotified(HelpSet helpSet)
        {
        bool isNotified = false;
        URL url = helpSet.getHelpSetURL();
        int32 size = JavaHelpSetNotifier.vector.size();
        Object[] urlArray = JavaHelpSetNotifier.vector.toArray();
        for (int32 i = 0; i < size; i++)
        {
            URL nextURL = ((URL)(Object)(urlArray[i]));
            if (JString.compareTo(JR.toString(url), JR.toString(nextURL)) == 0)
            {
                isNotified = true;
            }
        }
        JavaHelpSetNotifier.vector.add(url);
        return isNotified;
        }
    }
}

