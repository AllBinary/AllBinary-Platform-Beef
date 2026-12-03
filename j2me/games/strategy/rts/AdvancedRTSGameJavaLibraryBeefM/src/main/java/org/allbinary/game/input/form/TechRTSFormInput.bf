// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class TechRTSFormInput : RTSFormInput
    {
        public AllBinaryEventObject EVENT;
        public GameNotificationEvent noMoneyGameNotificationEvent;

        public void jfields_TechRTSFormInput()
        {
            this.EVENT = new AllBinaryEventObject(this);
        }
    

        public this(Group[] groupInterface) : base(groupInterface)
        {
            this.jfields_TechRTSFormInput();
        
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.noMoneyGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, SmallIntegerSingletonFactory.getInstance().getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        }
    

        public override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        base.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(allBinaryGameLayerManager));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        }
    

        public override void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int32 itemIndex)
        {
        base.process(layerManager);
        CommonStrings commonStrings = CommonStrings.getInstance();
        StringMaker stringMaker = new StringMaker();
        TechnologyRTSInterfaceImageItem technologyRTSInterfaceImageItem = ((TechnologyRTSInterfaceImageItem)(Object)(item));
        RTSInterface rtsInterface = technologyRTSInterfaceImageItem.getRtsInterface();
        this.logUtil.putF(JR.toString(stringMaker.append_("isUpgradeable: ").appendboolean(rtsInterface.isUpgradeable())), this, commonStrings.PROCESS);
        if (rtsInterface.isUpgradeable())
        {
            int32 cost = rtsInterface.getUpgradeCost();
            Capital capital = rtsPlayerLayerInterface.getCapital();
            stringMaker.delete_(0, stringMaker.length());
            this.logUtil.putF(JR.toString(stringMaker.appendint(cost).append_("<=").appendint(capital.getTotalMoney())), this, commonStrings.PROCESS);
            if (cost <= capital.getTotalMoney())
            {
                rtsPlayerLayerInterface.add(BuildingSound.getInstance());
                capital.removeMoney(cost);
                rtsInterface.upgrade();
                technologyRTSInterfaceImageItem.update();
                TechEventHandler.getInstance().fireEvent(this.EVENT);
            }
            else
            {
                rtsPlayerLayerInterface.add(ErrorSound.getInstance());
                if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
                {
                    GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent);
                }
            }
        }
        }
    }
}

