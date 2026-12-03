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

    public class PaymentProcessTag : StoreValidationTransformTag
    {
        public LogUtil logUtil;

        public void jfields_PaymentProcessTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_PaymentProcessTag();
        }
    

        public virtual String process()
        {
        {
            Object anyType = new PaymentProcessHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext);
            String helperClass = JR.getClass(anyType);
            Method method = helperClass.getMethod(this.commonStrings.PROCESS, null);
            String result = ((String)(Object)(method.invoke(anyType, null)));
            return result;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR))
            {
                this.logUtil.put("LicensingException", this, this.commonStrings.PROCESS, e);
            }
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public override int32 doStartTag()
        {
        {
            if (((JString.compareTo(this.getCommand(), GLOBALS2.AUTHORIZEORDEREVALBODYONERROR) == 0) || (JString.compareTo(this.getCommand(), GLOBALS2.AUTHORIZEORDERANDEVALBODY) == 0)) || (JString.compareTo(this.getCommand(), GLOBALS2.AUTHORIZEFORMEVALBODYONERROR) == 0))
            {
                this.pageContext.getOut().print(JR.cat(JR.str(this.process()), "<br />"));
                if (JString.compareTo(this.getCommand(), GLOBALS2.AUTHORIZEORDEREVALBODYONERROR) == 0)
                {
                    return this.SKIP_BODY;
                }
                else
                {
                    return this.EVAL_BODY_INCLUDE;
                }
            }
            else
            {
                { JR.Throw(new JException("No Such Payment Processing Command")); return default; }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return PaymentProcessTag.SKIP_BODY;
        }
        }
    }
}

