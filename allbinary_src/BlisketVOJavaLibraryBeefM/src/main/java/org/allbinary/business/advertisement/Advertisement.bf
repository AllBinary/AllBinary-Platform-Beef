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

    public class Advertisement : AdvertisementInterface
    {
        public String artist;
        public String artistLink;
        public String title;
        public String dateAdded;
        public String directory;
        public String framedLink;
        public int32 rank;
        public Money listPrice;
        public Money ourPrice;
        public AdvertisementImageInterface image;
        public AdvertisementProductInterface product;
        public AdvertisementThumbnailInterface thumbnail;
        public DisplayInBrowserContraintsInterface displayInBrowserContraintsInterface;
    

        public this()
        {
        this.displayInBrowserContraintsInterface = null;
        }
    

        public virtual String getArtist()
        {
        return this.artist;
        }
    

        public virtual void setArtist(String artist)
        {
        this.artist = artist;
        }
    

        public virtual String getArtistLink()
        {
        return this.artistLink;
        }
    

        public virtual void setArtistLink(String artistLink)
        {
        this.artistLink = artistLink;
        }
    

        public virtual String getTitle()
        {
        return this.title;
        }
    

        public virtual void setTitle(String title)
        {
        this.title = title;
        }
    

        public virtual String getDateAdded()
        {
        return this.dateAdded;
        }
    

        public virtual void setDateAdded(String dateAdded)
        {
        this.dateAdded = dateAdded;
        }
    

        public virtual String getDirectory()
        {
        return this.directory;
        }
    

        public virtual void setDirectory(String directory)
        {
        this.directory = directory;
        }
    

        public virtual String getFramedLink()
        {
        return this.framedLink;
        }
    

        public virtual void setFramedLink(String framedLink)
        {
        this.framedLink = framedLink;
        }
    

        public virtual Money getListPrice()
        {
        return this.listPrice;
        }
    

        public virtual void setListPrice(Money listPrice)
        {
        this.listPrice = listPrice;
        }
    

        public virtual Money getOurPrice()
        {
        return this.ourPrice;
        }
    

        public virtual void setOurPrice(Money ourPrice)
        {
        this.ourPrice = ourPrice;
        }
    

        public virtual int32 getRank()
        {
        return this.rank;
        }
    

        public virtual void setRank(int32 rank)
        {
        this.rank = rank;
        }
    

        public virtual AdvertisementImageInterface getImage()
        {
        return this.image;
        }
    

        public virtual void setImage(AdvertisementImageInterface image)
        {
        this.image = image;
        }
    

        public virtual AdvertisementProductInterface getProduct()
        {
        return this.product;
        }
    

        public virtual void setProduct(AdvertisementProductInterface product)
        {
        this.product = product;
        }
    

        public virtual AdvertisementThumbnailInterface getThumbnail()
        {
        return this.thumbnail;
        }
    

        public virtual void setThumbnail(AdvertisementThumbnailInterface thumbnail)
        {
        this.thumbnail = thumbnail;
        }
    

        public virtual DisplayInBrowserContraintsInterface getDisplayInBrowserContraintsInterface()
        {
        return this.displayInBrowserContraintsInterface;
        }
    }
}

