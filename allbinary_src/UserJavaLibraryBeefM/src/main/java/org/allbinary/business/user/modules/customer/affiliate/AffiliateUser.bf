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

    public class AffiliateUser : User
    {
        public AffiliateSales affiliateSales;
    

        public this() : base()
        {
        
        this.affiliateSales = new AffiliateSales();
        }
    

        public this(HashMap userHashMap) : base(userHashMap)
        {
        
        this.affiliateSales = new AffiliateSales();
        }
    

        public override void validateSession(WeblisketSessionInterface weblisketSession)
        {
        base.validateSession(weblisketSession);
        this.updateSession(weblisketSession);
        }
    

        public override void updateSession(WeblisketSessionInterface weblisketSession)
        {
        weblisketSession.setStoreName(this.getPermissions());
        }
    

        public override Object isSessionValid()
        {
        return this.affiliateSales.isValid();
        }
    }
}

