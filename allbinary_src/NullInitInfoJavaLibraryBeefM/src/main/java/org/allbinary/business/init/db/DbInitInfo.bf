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

    public class DbInitInfo : DbConnectionInfo
    {
    

        public this(String initFileName, bool read) : base()
        {
        
        }
    

        public override String getUrl()
        {
        String url = base.getUrl();
        PreLogUtil.put(JR.cat("Url: ", JR.str(url)), this, "getUrl");
        return url;
        }
    

        public virtual void write()
        {
        }
    

        public void load()
        {
        }
    

        public virtual void setHasRead(bool value)
        {
        }
    }
}

