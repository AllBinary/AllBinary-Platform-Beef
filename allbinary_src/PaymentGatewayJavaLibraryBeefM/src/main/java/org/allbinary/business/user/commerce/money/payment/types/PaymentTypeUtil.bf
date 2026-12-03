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

    public class PaymentTypeUtil
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String PAYMENTGATEWAYFILEPATHSTRING;
        public String SHIPPINGMETHODSFILENAME;
        public String defaultName;
        public BasicArrayList paymentTypeVector;
        public static PaymentTypeUtil instance;

        static this()
        {
            PaymentTypeUtil.instance = new PaymentTypeUtil();
            {
            }
        }

        public void jfields_PaymentTypeUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.SHIPPINGMETHODSFILENAME = "paymentGatewayTypes.xml";
            this.defaultName = null;
            this.paymentTypeVector = new BasicArrayListD();
        }
    
    

        public static PaymentTypeUtil getInstance()
        {
        return PaymentTypeUtil.instance;
        }
    

        public this()
        {
            this.jfields_PaymentTypeUtil();
        StringMaker stringBuffer = new StringMaker();
        String sep = AbPathData.getInstance().SEPARATOR;
        stringBuffer.append_(sep);
        stringBuffer.append_("generic");
        stringBuffer.append_(sep);
        stringBuffer.append_("user");
        stringBuffer.append_(sep);
        stringBuffer.append_("commerce");
        stringBuffer.append_(sep);
        stringBuffer.append_("money");
        stringBuffer.append_(sep);
        stringBuffer.append_("payment");
        stringBuffer.append_(sep);
        stringBuffer.append_("gateway");
        stringBuffer.append_(sep);
        this.PAYMENTGATEWAYFILEPATHSTRING = JR.toString(stringBuffer);
        }
    

        public virtual void add(PaymentType paymentType)
        {
        this.paymentTypeVector.add(paymentType);
        }
    

        public virtual PaymentType get(String paymentTypeString)
        {
        int32 size = this.paymentTypeVector.size();
        for (int32 i = 0; i < size; i++)
        {
            PaymentType paymentType = ((PaymentType)(Object)(this.paymentTypeVector.get(i)));
            if (JString.compareTo(paymentType.getBasicPaymentType().getName(), paymentTypeString) == 0)
            {
                return paymentType;
            }
        }
        { JR.Throw(new JException(JR.cat("Unknown PaymentType: ", JR.str(paymentTypeString)))); return default; }
        }
    

        public virtual void initDefault(String storeName)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT))
        {
            this.logUtil.putF(JR.cat("initDefault Payment: ", JR.str(this.defaultName)), this, "initDefault");
        }
        if (StringValidationUtil.getInstance().isEmpty(this.defaultName))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(URLGLOBALS.getMainPath());
            stringBuffer.append_(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH);
            stringBuffer.append_(storeName);
            stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
            stringBuffer.append_(this.PAYMENTGATEWAYFILEPATHSTRING);
            AbPath abPath = ((AbPath)(Object)(new AbPath(JR.toString(stringBuffer), this.SHIPPINGMETHODSFILENAME)));
            String data = new CryptFileReader(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION).get(abPath);
            Document document = DomDocumentHelper.create(data);
            NodeList nodeList = document.getElementsByTagName(PaymentGatewaysData.NAME);
            for (int32 index = 0; index < nodeList.getLength(); index++)
            {
                Node node = nodeList.item(index);
                Node defaultPaymentGatewayNode = DomSearchHelper.getNode(EntryData.getInstance().DEFAULT, node.getChildNodes());
                String defaultPaymentGatewayNodeValue = DomNodeHelper.getTextNodeValue(defaultPaymentGatewayNode);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT))
                {
                    this.logUtil.putF(JR.cat("DefaultPaymentGatewayNodeValue: ", JR.str(defaultPaymentGatewayNodeValue)), this, "initDefault");
                }
                if (!(StringValidationUtil.getInstance().isEmpty(defaultPaymentGatewayNodeValue)))
                {
                    this.defaultName = defaultPaymentGatewayNodeValue;
                }
            }
        }
        }
    

        public virtual PaymentType getDefault(String storeName)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT))
        {
            this.logUtil.putF(this.commonStrings.START, this, "getDefault");
        }
        this.initDefault(storeName);
        if (!(StringValidationUtil.getInstance().isEmpty(this.defaultName)))
        {
            return this.get(this.defaultName);
        }
        { JR.Throw(new JException(JR.cat("No Default: ", JR.str(this.defaultName)))); return default; }
        }
    

        public virtual bool isContain(PaymentType paymentType)
        {
        return this.paymentTypeVector.contains(paymentType);
        }
    

        public virtual BasicArrayList difference(BasicArrayList a_PaymentTypeVector)
        {
        BasicArrayList diff = new BasicArrayListD();
        int32 size = this.paymentTypeVector.size();
        for (int32 i = 0; i < size; i++)
        {
            PaymentType paymentType = ((PaymentType)(Object)(this.paymentTypeVector.get(i)));
            if (!(a_PaymentTypeVector.contains(paymentType)))
            {
                diff.add(paymentType);
            }
        }
        return diff;
        }
    }
}

