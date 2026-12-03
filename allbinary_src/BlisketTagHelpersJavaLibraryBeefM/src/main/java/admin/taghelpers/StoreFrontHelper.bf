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

    public class StoreFrontHelper : TagHelper
    {
        public StoreFrontInterface storeFrontInterface;
        public String currentLocation;
        public String currentHomeLocation;
    

        public this(HashMap hashMap, PageContext pageContext)
        {
        String storeName = ((String)(Object)(hashMap.get(StoreFrontData.getInstance().NAME)));
        if (storeName != null)
        {
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName);
            this.currentLocation = new Replace(CommonSeps.getInstance().SPACE, "%20").all(JR.cat(JR.str(this.storeFrontInterface.getCurrentHostName()), JR.str(this.storeFrontInterface.getCurrentHostNamePath())));
            this.currentHomeLocation = new Replace(CommonSeps.getInstance().SPACE, "%20").all(JR.cat(JR.str(this.storeFrontInterface.getCurrentHomeHostName()), JR.str(this.storeFrontInterface.getCurrentHomeHostNamePath())));
        }
        else
        {
            StringUtil stringUtil = StringUtil.getInstance();
            this.storeFrontInterface = new StoreFront();
            this.currentLocation = stringUtil.EMPTY_STRING;
            this.currentHomeLocation = stringUtil.EMPTY_STRING;
        }
        }
    

        public virtual String getCurrentLocation()
        {
        return this.currentLocation;
        }
    

        public virtual String getCurrentHomeLocation()
        {
        return this.currentHomeLocation;
        }
    }
}

