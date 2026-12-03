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

    public class LastKeyAIVisitor : Visitor
    {
        public LogUtil logUtil;
        public Object TRUE;

        public void jfields_LastKeyAIVisitor()
        {
            this.logUtil = LogUtil.getInstance();
            this.TRUE = BooleanFactory.getInstance().TRUE;
        }
    

        public this()
        {
            this.jfields_LastKeyAIVisitor();
        }
    

        public override Object visit(Object anyType)
        {
        {
            BasicAI basicAI = ((BasicAI)(Object)(anyType));
            int32 key = basicAI.getLastKey();
            if (key != (-1))
            {
                basicAI.processKeyAI(key);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.VISIT, e);
        }
        return this.TRUE;
        }
    }
}

