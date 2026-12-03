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

    public class AcceptableResponseUtil
    {
        public BasicArrayList candidateVector;
        public BasicArrayList tagNameVector;
        public static AcceptableResponseUtil instance;

        static this()
        {
            AcceptableResponseUtil.instance = new AcceptableResponseUtil();
            {
        TsUtil.getInstance().hashCode(AcceptableResponseFactory.getInstance().HTML);
            }
        }

        public this()
        {
            this.jfields_AcceptableResponseUtil();
        }

        public void jfields_AcceptableResponseUtil()
        {
            this.candidateVector = new BasicArrayListD();
            this.tagNameVector = new BasicArrayListD();
        }
    

        public static AcceptableResponseUtil getInstance()
        {
        return AcceptableResponseUtil.instance;
        }
    
    

        public virtual String get(int32 index)
        {
        return ((String)(Object)(this.candidateVector.get(index)));
        }
    

        public virtual String getTagName(int32 index)
        {
        return ((String)(Object)(this.tagNameVector.get(index)));
        }
    

        public virtual int32 size()
        {
        return this.candidateVector.size();
        }
    }
}

