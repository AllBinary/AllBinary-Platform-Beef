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

    public interface AdvertisementInterface
    {
        String getArtist();
        String getArtistLink();
        String getTitle();
        String getDateAdded();
        String getDirectory();
        String getFramedLink();
        Money getListPrice();
        Money getOurPrice();
        int32 getRank();
        AdvertisementImageInterface getImage();
        AdvertisementProductInterface getProduct();
        AdvertisementThumbnailInterface getThumbnail();
        DisplayInBrowserContraintsInterface getDisplayInBrowserContraintsInterface();
        void setArtist(String artist);
        void setArtistLink(String artistLink);
        void setTitle(String title);
        void setDateAdded(String dateAdded);
        void setDirectory(String directory);
        void setFramedLink(String framedLink);
        void setRank(int32 rank);
        void setImage(AdvertisementImageInterface AdvertisementImageInterface);
        void setProduct(AdvertisementProductInterface AdvertisementProductInterface);
        void setThumbnail(AdvertisementThumbnailInterface AdvertisementThumbnailInterface);
    }
}

