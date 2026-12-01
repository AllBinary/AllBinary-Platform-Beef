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

    public class PathData
    {
        public int32 OFFSET;
        public static PathData instance;

        static this()
        {
            PathData.instance = new PathData();
        }

        public this()
        {
            this.jfields_PathData();
        }

        public void jfields_PathData()
        {
            this.OFFSET = 400;
        }
    

        public static PathData getInstance()
        {
        return PathData.instance;
        }
    }
}

