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

    public class PersistentInputMapping
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public EnumerationUtil enumerationUtil;
        public InputToGameKeyMapping inputMapping;
        public InputMappingEventListenerInterface inputMappingEventListenerInterface;
        public InputPersistance inputPersistance;
        public InputMappingEvent inputMappingEvent;
        public static Object instance;

        static this()
        {
            PersistentInputMapping.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_PersistentInputMapping()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.enumerationUtil = EnumerationUtil.getInstance();
            this.inputMapping = new InputToGameKeyMapping();
            this.inputMappingEventListenerInterface = NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER;
            this.inputMappingEvent = new InputMappingEvent(this);
        }
    

        public static PersistentInputMapping getNullInstance()
        {
        if (JR.same(PersistentInputMapping.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            PersistentInputMapping.instance = new PersistentInputMapping(GamePersistanceStrings.getInstance().SAVED_INPUT_CONFIGURATION_RECORD_ID);
        }
        return ((PersistentInputMapping)(Object)(PersistentInputMapping.instance));
        }
    

        public this(String name)
        {
            this.jfields_PersistentInputMapping();
        this.inputPersistance = new InputPersistance(name);
        }
    

        public virtual int32 getTotalMapped()
        {
        return this.getInputMapping().getHashtable().size();
        }
    

        public virtual bool isDefaultNew()
        {
        return false;
        }
    

        public virtual InputToGameKeyMapping getDefault()
        {
        return InputToGameKeyMapping.getNullInstance();
        }
    

        public virtual void setDefault(AbeClientInformationInterface abeClientInformation)
        {
        this.getInputMapping().removeAll();
        this.getInputMapping().addMapping(this.getDefault());
        this.save(abeClientInformation);
        }
    

        public virtual void update(AbeClientInformationInterface abeClientInformation)
        {
        this.inputPersistance.deleteAll(abeClientInformation);
        this.save(abeClientInformation);
        }
    

        public virtual void save(AbeClientInformationInterface abeClientInformation)
        {
        this.inputPersistance.save(abeClientInformation, this.getInputMapping().getHashtable());
        this.inputMappingEvent.setInputToGameKeyMapping(this.getInputMapping());
        if (this.getInputMappingEventListenerInterface() != null)
        {
            this.getInputMappingEventListenerInterface().onInputMappingEvent(this.inputMappingEvent);
        }
        }
    

        public virtual void init(AbeClientInformationInterface abeClientInformation)
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
        {
            this.inputPersistance.loadAll(abeClientInformation);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            this.inputPersistance.deleteRecoreStore(abeClientInformation);
            this.setDefault(abeClientInformation);
            this.inputPersistance.loadAll(abeClientInformation);
        }
        BasicArrayList list = this.inputPersistance.getList();
        int32 totalMappedTo = 0;
        int32 size = list.size();
        ABHashtable hashtable = null;
        Enumeration enumeration = null;
        Input mappedToInput = null;
        Input gameActionInput = null;
        for (int32 index = 0; index < size; index++)
        {
            hashtable = ((ABHashtable)(Object)(list.objectArray[index]));
            enumeration = hashtable.keys();
            while (this.enumerationUtil.hasMoreElements(enumeration))
            {
                mappedToInput = ((Input)(Object)(this.enumerationUtil.nextElement(enumeration)));
                gameActionInput = ((Input)(Object)(hashtable.get(mappedToInput)));
                totalMappedTo++;
                this.getInputMapping().add(gameActionInput, mappedToInput);
            }
        }
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("End - Total Loaded Keys Mapped: ");
        stringBuffer.appendint(this.getTotalMapped());
        stringBuffer.append_(" to: ");
        stringBuffer.appendint(totalMappedTo);
        this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.INIT);
        }
    

        public virtual void setInputMappingEventListenerInterface(InputMappingEventListenerInterface inputMappingEventListenerInterface)
        {
        this.inputMappingEventListenerInterface = inputMappingEventListenerInterface;
        }
    

        public InputMappingEventListenerInterface getInputMappingEventListenerInterface()
        {
        return this.inputMappingEventListenerInterface;
        }
    

        public virtual InputToGameKeyMapping getInputMapping()
        {
        return this.inputMapping;
        }
    

        public virtual bool isDelete(Input input)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    

        public virtual bool isSystemInput(Input input)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    }
}

