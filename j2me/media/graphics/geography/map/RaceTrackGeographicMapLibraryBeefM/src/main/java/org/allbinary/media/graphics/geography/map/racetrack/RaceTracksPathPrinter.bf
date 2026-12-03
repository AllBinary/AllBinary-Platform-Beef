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

    public class RaceTracksPathPrinter
    {

        public this()
        {
        }
    

        public void printPath(BasicArrayList list)
        {
        int32 size = list.size();
        for (int32 index = 0; index < size; index++)
        {
            Object anyType = list.get(index);
            PreLogUtil.put(JR.toString(new StringMaker().append_("pathList.add(cellPositionFactory.getInstance").append_(JR.toString(anyType)).append_(");")), this, "printPath");
        }
        }
    

        public virtual void printPaths(BasicArrayList list)
        {
        int32 size = list.size();
        for (int32 index = 0; index < size; index++)
        {
            JSystem.out_.println(JR.toString(new StringMaker().append_(" Path ").appendint(index).append_(CommonLabels.getInstance().COLON_SEP)));
            this.printPath(((BasicArrayList)(Object)(list.get(index))));
        }
        }
    }
}

