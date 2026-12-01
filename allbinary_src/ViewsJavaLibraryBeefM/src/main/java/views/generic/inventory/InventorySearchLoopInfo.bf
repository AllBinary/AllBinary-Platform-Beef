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

    public class InventorySearchLoopInfo
    {
        public int32 lastPage;
        public int32 currentPage;
        public int32 numberOfResultsOnCurrentPage;
        public int32 numberOfResults;
        public String CURRENT;
        public String NUM;
        public String LAST;

        public this()
        {
            this.jfields_InventorySearchLoopInfo();
        }

        public void jfields_InventorySearchLoopInfo()
        {
            this.lastPage = -1;
            this.currentPage = -1;
            this.numberOfResultsOnCurrentPage = 0;
            this.numberOfResults = 0;
            this.CURRENT = "current: ";
            this.NUM = " num: ";
            this.LAST = " last: ";
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.CURRENT);
        stringBuffer.appendint(this.currentPage);
        stringBuffer.append_(this.NUM);
        stringBuffer.appendint(this.numberOfResults);
        stringBuffer.append_(this.LAST);
        stringBuffer.appendint(this.lastPage);
        return JR.toString(stringBuffer);
        }
    }
}

