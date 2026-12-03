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

    public class BasicTransformer : AbTransformer
    {
        public LogUtil logUtil;
        public StreamUtil streamUtil;
        public AbeClientInformationInterface abeClientInformation;

        public void jfields_BasicTransformer()
        {
            this.logUtil = LogUtil.getInstance();
            this.streamUtil = StreamUtil.getInstance();
        }
    

        public this(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_BasicTransformer();
        
        this.abeClientInformation = abeClientInformation;
        this.setTemplateAsInputStream();
        }
    

        public void setEncryptedTemplateFileAsInputStream(AbFile file)
        {
        ByteArrayOutputStream outputStream = null;
        AbFileInputStream inputStream = null;
        {
            defer
            {
            this.streamUtil.close(outputStream);
            this.streamUtil.close(inputStream);
            }
            outputStream = new ByteArrayOutputStream();
            inputStream = AbFileInputStream.createFromAbFile(file);
            outputStream = ((ByteArrayOutputStream)(Object)(this.streamUtil.get(inputStream, outputStream, new int8[16384])));
            AbCrypt abCrypt = new AbCrypt(KeySpecFactory.DESEDE, AbKeys.getInstance().getKey(this.abeClientInformation, file.getAbsolutePath()));
            int8[] decrypted = abCrypt.decrypt(outputStream.toByteArray());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
            {
                this.logUtil.putF(JR.cat("Decrypted Template: \n", JR.str(JString.newString(decrypted))), this, "setEncryptedTemplateFileAsInputStream(file)");
            }
            this.setInputStream(((InputStream)(Object)(new ByteArrayInputStream(decrypted))));
            this.setURIResolver(((URIResolver)(Object)(new BasicUriResolver(TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION))));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Failed to get Encrypted File: ");
                stringBuffer.append_(file.getPath());
                stringBuffer.append_(" \nName:");
                stringBuffer.append_(file.getName());
                this.logUtil.put(JR.toString(stringBuffer), this, "setEncryptedTemplateFileAsInputStream()", e);
            }
            { JR.Throw(e); return; }
        }
        }
    

        public void setEncryptedTemplateAsInputStream()
        {
        ByteArrayOutputStream outputStream = null;
        ByteArrayInputStream inputStream = null;
        {
            defer
            {
            this.streamUtil.close(outputStream);
            this.streamUtil.close(inputStream);
            }
            outputStream = new ByteArrayOutputStream();
            inputStream = new ByteArrayInputStream(JString.getBytes(this.getTransformInfoInterface().getTemplate()));
            outputStream = ((ByteArrayOutputStream)(Object)(this.streamUtil.get(inputStream, outputStream, new int8[16384])));
            AbCrypt abCrypt = new AbCrypt(KeySpecFactory.DESEDE, AbKeys.getInstance().getKey(this.abeClientInformation, this.getTransformInfoInterface().getName()));
            int8[] decrypted = abCrypt.decrypt(outputStream.toByteArray());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
            {
                this.logUtil.putF(JR.cat("Decrypted Template: \n", JR.str(JR.toString(decrypted))), this, "setEncryptedTemplateAsInputStream()");
            }
            this.setInputStream(((InputStream)(Object)(new ByteArrayInputStream(decrypted))));
            this.setURIResolver(((URIResolver)(Object)(new BasicUriResolver(TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION))));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                this.logUtil.put(JR.cat("Failed to set with template: ", JR.str(this.getTransformInfoInterface().getTemplateFilePath())), this, "setEncryptedTemplateFileAsInputStream()", e);
            }
            { JR.Throw(e); return; }
        }
        }
    

        public void setTemplateAsInputStream()
        {
        AbFileInputStream inputStream = null;
        ByteArrayOutputStream outputStream = null;
        {
            defer
            {
            this.streamUtil.close(outputStream);
            this.streamUtil.close(inputStream);
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
            {
                this.logUtil.putF(this.getTransformInfoInterface().log(), this, "setTemplateAsInputStream()");
            }
            TransformInfoTemplateData transformInfoTemplateData = TransformInfoTemplateData.getInstance();
            PathUtil pathUtil = PathUtil.getInstance();
            if (this.getTransformInfoInterface().getTemplateFilePath() != null)
            {
                String extension_ = pathUtil.getExtensionWithAbPath(this.getTransformInfoInterface().getTemplateFilePath());
                String filePath = pathUtil.getWithoutExtensionWithAbPath(this.getTransformInfoInterface().getTemplateFilePath());
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
                {
                    this.logUtil.putF(this.getTransformInfoInterface().log(), this, "setTemplateAsInputStream()");
                }
                if (JString.compareTo(extension_, transformInfoTemplateData.UNCRYPTED_EXTENSION) == 0)
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_(filePath);
                    stringBuffer.append_(AbPathData.getInstance().EXTENSION_SEP);
                    stringBuffer.append_(transformInfoTemplateData.ENCRYPTED_EXTENSION);
                    AbFile encFile = AbFile.createAbFile(JR.toString(stringBuffer));
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
                    {
                        this.logUtil.putF(this.getTransformInfoInterface().log(), this, "setTemplateAsInputStream()");
                    }
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
                    {
                        stringBuffer = new StringMaker();
                        stringBuffer.append_("Encrypted Template File isFile=");
                        stringBuffer.appendboolean(encFile.isFile());
                        stringBuffer.append_("\nEncTemplateFilePath: ");
                        stringBuffer.append_(encFile.getPath());
                        this.logUtil.putF(JR.toString(stringBuffer), this, "setTemplateAsInputStream()");
                    }
                    if (encFile.isFile())
                    {
                        this.setEncryptedTemplateFileAsInputStream(encFile);
                        return;
                    }
                    else
                    {
                        AbFile file = AbFile.createAbFileFromAbPath(this.getTransformInfoInterface().getTemplateFilePath());
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
                        {
                            this.logUtil.putF(this.getTransformInfoInterface().log(), this, "setTemplateAsInputStream()");
                        }
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
                        {
                            this.logUtil.putF(JR.cat("Template File isFile=", JR.str(file.isFile())), this, "setTemplateAsInputStream()");
                        }
                        if (file.isFile())
                        {
                            inputStream = AbFileInputStream.createFromAbFile(file);
                            outputStream = new ByteArrayOutputStream();
                            outputStream = ((ByteArrayOutputStream)(Object)(this.streamUtil.get(inputStream, outputStream, new int8[16384])));
                            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
                            {
                                this.logUtil.putF(JR.cat("Template: ", JR.str(JR.toString(outputStream))), this, "getTemplateAsInputStream()");
                            }
                            this.setInputStream(((InputStream)(Object)(new ByteArrayInputStream(outputStream.toByteArray()))));
                            this.setURIResolver(((URIResolver)(Object)(new BasicUriResolver(transformInfoTemplateData.UNCRYPTED_EXTENSION))));
                            return;
                        }
                    }
                }
                else if (JString.compareTo(extension_, transformInfoTemplateData.ENCRYPTED_EXTENSION) == 0)
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_(filePath);
                    stringBuffer.append_(AbPathData.getInstance().EXTENSION_SEP);
                    stringBuffer.append_(transformInfoTemplateData.ENCRYPTED_EXTENSION);
                    AbFile file = AbFile.createAbFile(JR.toString(stringBuffer));
                    if (file.isFile())
                    {
                        this.setEncryptedTemplateFileAsInputStream(file);
                    }
                }
                else
                {
                    { JR.Throw(new JException(JR.cat("View Template File Type Is Not Recognized: ", JR.str(this.getTransformInfoInterface().getTemplateFilePath())))); return; }
                }
            }
            else
            {
                this.setEncryptedTemplateAsInputStream();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                this.logUtil.put("Failed to get Template Data", this, "setTemplateAsInputStream()", e);
            }
            { JR.Throw(e); return; }
        }
        { JR.Throw(new JException("Error setTemplateAsInputStream()")); return; }
        }
    }
}

