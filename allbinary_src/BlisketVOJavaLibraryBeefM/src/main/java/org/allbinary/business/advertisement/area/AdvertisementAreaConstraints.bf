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

    public class AdvertisementAreaConstraints : AdvertisementAreaConstraintsInterface
    {
        public DisplayInBrowserContraintsInterface displayInBrowserContraintsInterface;
        public TwoDimensionalConstraintInterface twoDimensionConstraintsInterface;
    

        public this(Document document)
        {
        Node node = DomSearchHelper.getNode(AdvertisementAreaData.getInstance().NAME, document.getChildNodes());
        this.displayInBrowserContraintsInterface = new DisplayInBrowserContraints(node);
        this.twoDimensionConstraintsInterface = new TwoDimensionalConstraint(node);
        }
    

        public virtual void setDisplayInBrowserContraints(DisplayInBrowserContraintsInterface displayInBrowserContraintsInterface)
        {
        this.displayInBrowserContraintsInterface = displayInBrowserContraintsInterface;
        }
    

        public virtual void getTwoDimensionContraints(TwoDimensionalConstraintInterface twoDimensionConstraintsInterface)
        {
        this.twoDimensionConstraintsInterface = twoDimensionConstraintsInterface;
        }
    

        public virtual DisplayInBrowserContraintsInterface getDisplayInBrowserContraints()
        {
        return this.displayInBrowserContraintsInterface;
        }
    

        public virtual TwoDimensionalConstraintInterface getTwoDimensionContraints()
        {
        return this.twoDimensionConstraintsInterface;
        }
    }
}

