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

    public interface AdvertisementsInterface
    {
        void add(AdvertisementInterface advertisementInterface);
        AdvertisementInterface get(int32 index);
        int32 getCurrentPageNum();
        String getErrorDescription();
        String getErrorNum();
        int32 getNumberOfPosters();
        int32 getNumberOfProductsInPage();
        int32 getStatusCode();
        int32 getTotalNumberOfProducts();
        bool isSearchValid();
        void setCurrentPageNum(int32 currentPageNum);
        void setErrorDescription(String errorDescription);
        void setErrorNum(String errorNum);
        void setNumberOfProductsInPage(int32 numberOfProductsInPage);
        void setStatusCode(int32 statusCode);
        void setTotalNumberOfProducts(int32 totalNumberOfProducts);
    }
}

