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

    public interface AdvertisementSearchInterface
    {
        AdvertisementWebsiteInterface getWebSite();
        AdvertisementCategoryInterface getCategory();
        TwoDimensionalConstraintInterface getSizeConstraints();
        PriceConstraintInterface getPricingConstraints();
        int32 getPageNumber();
        int32 getProductsPerPage();
        HashMap getSearchParams();
        void setCategory(AdvertisementCategoryInterface advertisementCategoryInterface);
        void setSizeConstraints(TwoDimensionalConstraintInterface twoDimensionConstraintsInterface);
        void setPricingConstraints(PriceConstraintInterface priceConstraintInterface);
        void setPageNumber(int32 pageNumber);
        void setProductsPerPage(int32 productsPerPage);
        void setSearchParams(HashMap columnAndKeywordHashMap);
    }
}

