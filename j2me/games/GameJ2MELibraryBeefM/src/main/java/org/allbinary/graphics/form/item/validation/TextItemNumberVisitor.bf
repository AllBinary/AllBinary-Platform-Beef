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

    public class TextItemNumberVisitor : Visitor
    {
        public LogUtil logUtil;

        public void jfields_TextItemNumberVisitor()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_TextItemNumberVisitor();
        }
    

        public override Object visit(Object anyType)
        {
        String value = ((String)(Object)(anyType));
        if (JString.length(value) < 2)
        {
            StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
            if (stringValidationUtil.isNumber(value))
            {
                return BooleanFactory.getInstance().TRUE;
            }
            else
            {
                {
                    TextNotificationUtil.getInstance().fireError("Numbers Only");
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    CommonStrings commonStrings = CommonStrings.getInstance();
                    this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.VISIT, e);
                }
                return BooleanFactory.getInstance().FALSE;
            }
        }
        else
        {
            return BooleanFactory.getInstance().FALSE;
        }
        }
    }
}

