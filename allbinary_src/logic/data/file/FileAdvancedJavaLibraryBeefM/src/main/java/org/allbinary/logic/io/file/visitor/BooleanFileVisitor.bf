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

    public class BooleanFileVisitor : VisitorInterface
    {
        public CommonStrings commonStrings;
        public BasicArrayList filterStringBasicArrayList;

        public void jfields_BooleanFileVisitor()
        {
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(BasicArrayList filterStringBasicArrayList)
        {
            this.jfields_BooleanFileVisitor();
        this.setFilterStringBasicArrayList(filterStringBasicArrayList);
        PreLogUtil.put(JR.cat("Filter BasicArrayList: ", JR.str(JR.toString(this.getFilterStringBasicArrayList()))), this, this.commonStrings.CONSTRUCTOR);
        }
    

        public virtual Object visit(Object anyType)
        {
        return ((Object)(this.visit(((AbFile)(Object)(anyType)))));
        }
    

        public virtual Object visit(AbFile file)
        {
        BasicArrayList list = this.getFilterStringBasicArrayList();
        int32 size = list.size();
        String nextFileFilterString = null;
        for (int32 index = 0; index < size; index++)
        {
            nextFileFilterString = ((String)(Object)(list.get(index)));
            if (this.visit(file, nextFileFilterString).booleanValue())
            {
                return true;
            }
        }
        return false;
        }
    

        public virtual BasicArrayList getFilterStringBasicArrayList()
        {
        return this.filterStringBasicArrayList;
        }
    

        public virtual void setFilterStringBasicArrayList(BasicArrayList filterStringBasicArrayList)
        {
        this.filterStringBasicArrayList = filterStringBasicArrayList;
        }
    

        public virtual Object visit(AbFile file, String fileNameString)
        {
        return false;
        }
    }
}

