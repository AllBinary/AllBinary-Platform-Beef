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

    public class AcceptableResponse
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;

        public void jfields_AcceptableResponse()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(String candidate, String tagName, int32 index)
        {
            this.jfields_AcceptableResponse();
        this.logUtil.putF(tagName, this, this.commonStrings.CONSTRUCTOR);
        AcceptableResponseUtil acceptableResponseUtil = AcceptableResponseUtil.getInstance();
        acceptableResponseUtil.candidateVector.addAt(index, candidate);
        acceptableResponseUtil.tagNameVector.addAt(index, tagName);
        }
    }
}

