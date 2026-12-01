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

    public class JvmStatisticsData
    {
        public const String JVM_STATISTICS = "JVM_STATISTICS_";
        public static String NAME;
        public static String TOTAL_MEMORY_BYTES;
        public static String TOTAL_MEMORY_KILOBYTES;
        public static String TOTAL_MEMORY_MEGABYTES;
        public static String FREE_MEMORY_BYTES;
        public static String FREE_MEMORY_KILOBYTES;
        public static String FREE_MEMORY_MEGABYTES;
        public static String MAX_MEMORY_BYTES;
        public static String MAX_MEMORY_KILOBYTES;
        public static String MAX_MEMORY_MEGABYTES;
        public static String NUMBER_OF_THREADS;

        static this()
        {
            JvmStatisticsData.NAME = JR.cat(JR.str(JvmStatisticsData.JVM_STATISTICS), "NAME");
            JvmStatisticsData.TOTAL_MEMORY_BYTES = JR.cat(JR.str(JvmStatisticsData.JVM_STATISTICS), "TOTAL_MEMORY_BYTES");
            JvmStatisticsData.TOTAL_MEMORY_KILOBYTES = JR.cat(JR.str(JvmStatisticsData.JVM_STATISTICS), "TOTAL_MEMORY_KILOBYTES");
            JvmStatisticsData.TOTAL_MEMORY_MEGABYTES = JR.cat(JR.str(JvmStatisticsData.JVM_STATISTICS), "TOTAL_MEMORY_MEGABYTES");
            JvmStatisticsData.FREE_MEMORY_BYTES = JR.cat(JR.str(JvmStatisticsData.JVM_STATISTICS), "FREE_MEMORY_BYTES");
            JvmStatisticsData.FREE_MEMORY_KILOBYTES = JR.cat(JR.str(JvmStatisticsData.JVM_STATISTICS), "FREE_MEMORY_KILOBYTES");
            JvmStatisticsData.FREE_MEMORY_MEGABYTES = JR.cat(JR.str(JvmStatisticsData.JVM_STATISTICS), "FREE_MEMORY_MEGABYTES");
            JvmStatisticsData.MAX_MEMORY_BYTES = JR.cat(JR.str(JvmStatisticsData.JVM_STATISTICS), "MAX_MEMORY_BYTES");
            JvmStatisticsData.MAX_MEMORY_KILOBYTES = JR.cat(JR.str(JvmStatisticsData.JVM_STATISTICS), "MAX_MEMORY_KILOBYTES");
            JvmStatisticsData.MAX_MEMORY_MEGABYTES = JR.cat(JR.str(JvmStatisticsData.JVM_STATISTICS), "MAX_MEMORY_MEGABYTES");
            JvmStatisticsData.NUMBER_OF_THREADS = JR.cat(JR.str(JvmStatisticsData.JVM_STATISTICS), "NUMBER_OF_THREADS");
        }
    

        public this() : base()
        {
        
        }
    }
}

