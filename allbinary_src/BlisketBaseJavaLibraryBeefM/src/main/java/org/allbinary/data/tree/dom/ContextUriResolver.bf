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

    public class ContextUriResolver : URIResolver
    {
        public LogUtil logUtil;
        public URIResolverStrings uriResolverStrings;
        public BasicUriResolver basicURIResolver;

        public void jfields_ContextUriResolver()
        {
            this.logUtil = LogUtil.getInstance();
            this.uriResolverStrings = URIResolverStrings.getInstance();
        }
    

        public this(BasicUriResolver basicURIResolver)
        {
            this.jfields_ContextUriResolver();
        this.basicURIResolver = basicURIResolver;
        }
    

        public virtual Source resolve(String href, String base_)
        {
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(URLGLOBALS.getMainPath());
            stringBuffer.append_(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH);
            stringBuffer.append_(FREEBLISKET_PATH_GLOBALS.getInstance().INSTALLPATH);
            stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
            stringBuffer.append_(href);
            AbPath fileAbPath = new AbFilePath(JR.toString(stringBuffer));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XMLLOGGING))
            {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_(this.uriResolverStrings.ATTEMPT);
                stringBuffer.append_(href);
                stringBuffer.append_(this.uriResolverStrings.BASE);
                stringBuffer.append_(base_);
                stringBuffer.append_(this.uriResolverStrings.NEW_PATH);
                stringBuffer.append_(JR.toString(fileAbPath));
                stringBuffer.append_(this.uriResolverStrings.NOTE);
                stringBuffer.append_(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH);
                stringBuffer.append_(this.uriResolverStrings.URL_GLOBAL);
                stringBuffer.append_(this.uriResolverStrings.REQUIRED_EXTENSION);
                stringBuffer.append_(this.basicURIResolver.getExtension());
                this.logUtil.putF(JR.toString(stringBuffer), this, this.uriResolverStrings.RESOLVE);
            }
            return new StreamSource(new CryptFileReader(TransformInfoTemplateData.getInstance().UNCRYPTED_EXTENSION, TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION).getInputStream(fileAbPath));
        }
        if (JR.jcatching)
        {
            TransformerException e = (TransformerException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(new TransformerException(e)); return default; }
        }
        }
    

        public override String toString()
        {
        {
            return JR.cat(JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(FREEBLISKET_PATH_GLOBALS.getInstance().INSTALLPATH)), JR.str(this.uriResolverStrings.IMPORT_URL));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return "ContextUriResolver - Does not work without webapp path should be changed";
        }
        }
    }
}

