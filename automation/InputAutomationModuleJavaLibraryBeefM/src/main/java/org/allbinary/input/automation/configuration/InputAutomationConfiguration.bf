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

    public class InputAutomationConfiguration
    {
        public LogUtil logUtil;
        public bool installed;
        public List inputAutomationModuleConfigurationList;
        public const String FILENAME = "InputAutomationConfig.xml";

        public void jfields_InputAutomationConfiguration()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_InputAutomationConfiguration();
        }
    

        public static File getFile()
        {
        return new File(InputAutomationConfiguration.FILENAME);
        }
    

        public virtual bool isInstalled()
        {
        return this.installed;
        }
    

        public virtual void setInstalled(bool installed)
        {
        this.installed = installed;
        this.logUtil.putF(JR.cat("Installed: ", JR.str(installed)), this, "setIntalled");
        }
    

        public virtual List getInputAutomationModuleConfigurationList()
        {
        return this.inputAutomationModuleConfigurationList;
        }
    

        public virtual void save()
        {
        Document document = DomDocumentHelper.create();
        File file = new File(InputAutomationConfiguration.FILENAME);
        FileUtil.getInstance().copy(new AbPath(file.getAbsolutePath(), StringUtil.getInstance().EMPTY_STRING), new AbPath(JR.cat(JR.str(file.getAbsolutePath()), ".bak.xml"), StringUtil.getInstance().EMPTY_STRING));
        JAXBContext jaxbContext = JAXBContext.newInstance("InputAutomationConfiguration");
        Marshaller marshaller = jaxbContext.createMarshaller();
        marshaller.setProperty(Marshaller.JAXB_FORMATTED_OUTPUT, true);
        marshaller.marshal(this, document);
        DomDocumentFileHelper.save(FileWrapperUtil.wrapFile(file), document);
        }
    }
}

