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

    public class AbTransformer : BasicTransformerInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public TransformInfoInterface transformInfoInterface;
        public InputStream inputStream;
        public URIResolver uriResolver;

        public void jfields_AbTransformer()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface)
        {
            this.jfields_AbTransformer();
        this.transformInfoInterface = transformInfoInterface;
        }
    

        public virtual TransformInfoInterface getTransformInfoInterface()
        {
        return this.transformInfoInterface;
        }
    

        public virtual void setInputStream(InputStream inputStream)
        {
        this.inputStream = inputStream;
        }
    

        public virtual void setURIResolver(URIResolver uriResolver)
        {
        this.uriResolver = uriResolver;
        }
    

        public virtual InputStream getInputStream()
        {
        return this.inputStream;
        }
    

        public virtual URIResolver getURIResolver()
        {
        return this.uriResolver;
        }
    

        public virtual StreamSource getStreamSource()
        {
        return new StreamSource(this.getInputStream());
        }
    

        public virtual String translate(String xmlDocumentStr)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XMLLOGGING))
            {
                this.logUtil.putF(JR.cat("xml: \n", JR.str(xmlDocumentStr)), this, "translate(String xmlDocumentStr)");
            }
            if (this.getURIResolver() == null)
            {
                { JR.Throw(new JException("No URIResolver")); return default; }
            }
            String result = XslHelper.getInstance().translate(this.getURIResolver(), new StreamSource(this.getInputStream()), new StreamSource(new StringBufferInputStream(xmlDocumentStr)));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGING))
            {
                this.logUtil.putF(JR.cat("translated xml: ", JR.str(result)), this, "translate(String xmlDocumentStr)");
            }
            TransformInfoObjectConfigGenerator transformInfoObjectConfigGeneratorInterface = TransformInfoObjectConfigGeneratorFactory.getInstance().getInstance(this.getTransformInfoInterface());
            return transformInfoObjectConfigGeneratorInterface.process(result);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(this.transformInfoInterface.log(), this, "translate(document)", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

