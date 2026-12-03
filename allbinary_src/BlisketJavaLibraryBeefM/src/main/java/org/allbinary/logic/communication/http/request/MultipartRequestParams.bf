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

    public class MultipartRequestParams : RequestParams
    {
        public LogUtil logUtil;
        public bool special;

        public void jfields_MultipartRequestParams()
        {
            this.logUtil = LogUtil.getInstance();
            this.special = false;
        }
    

        public this(HttpServletRequest request) : base()
        {
            this.jfields_MultipartRequestParams();
        
        this.processMultipartRequest(request);
        }
    

        public this(PageContext pageContext) : base()
        {
            this.jfields_MultipartRequestParams();
        
        this.processMultipartRequest(((HttpServletRequest)(Object)(pageContext.getRequest())));
        }
    

        public virtual void setSpecial()
        {
        this.special = true;
        }
    

        public void processMultipartRequest(HttpServletRequest request)
        {
        {
            HashMap specialRequest = StdUtil.getInstance().createHashMap();
            List multipartRequestList = AbFileUploadFactory.getInstance().getFileItemStreamList(request);
            if (multipartRequestList != null)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
                {
                    this.logUtil.putF(JR.cat("FileItem List Size: ", JR.str(multipartRequestList.size())), this, "processMultipartRequest()");
                }
                Object[] fileItemArray = multipartRequestList.toArray();
                int32 size = ((int32)fileItemArray.Count);
                for (int32 index = 0; index < size; index++)
                {
                    FileItem fileItem = ((FileItem)(Object)(fileItemArray[index]));
                    String name = fileItem.getName();
                    if (StringValidationUtil.getInstance().isEmpty(name))
                    {
                        specialRequest.put(fileItem.getFieldName(), fileItem.getString());
                    }
                    else
                    {
                        specialRequest.put(fileItem.getFieldName(), fileItem);
                    }
                }
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
                {
                    this.logUtil.putF(JR.cat("Special Request Data: ", JR.str(JR.toString(specialRequest))), this, "processMultipartRequest()");
                }
                this.setSpecial();
                this.setMap(specialRequest);
            }
        }
        if (JR.jcatching)
        {
            InvalidContentTypeException e = (InvalidContentTypeException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
            {
                this.logUtil.putF("Using Normal RequestParams", this, "processMultipartRequest()");
            }
            base.setMap(request.getParameterMap());
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUESTERROR))
            {
                this.logUtil.putF("Should Not Occur", this, "processMultipartRequest()");
            }
            base.setMap(request.getParameterMap());
        }
        }
    

        public override HashMap toHashMap()
        {
        if (this.special)
        {
            return ((HashMap)(Object)(this.getMap()));
        }
        else
        {
            return base.toHashMap();
        }
        }
    }
}

