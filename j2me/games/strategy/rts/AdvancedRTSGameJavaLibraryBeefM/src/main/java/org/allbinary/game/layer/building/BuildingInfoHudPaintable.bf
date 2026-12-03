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

    public class BuildingInfoHudPaintable : SelectionHudPaintable
    {
        public LogUtil logUtil;
        public String HEALTH;
        public NumberStringHud productivityHud;
        public NumberStringHud efficiencyHud;
        public NumberStringHud healthHud;
        public NumberStringHud maxHealthHud;
        public PathFindingLayerInterface rtsLayer;
        public int32 currentHealth;
        public static BuildingInfoHudPaintable instance;

        static this()
        {
            BuildingInfoHudPaintable.instance = new BuildingInfoHudPaintable();
        }

        public void jfields_BuildingInfoHudPaintable()
        {
            this.logUtil = LogUtil.getInstance();
            this.HEALTH = "Health:";
            this.rtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
            this.currentHealth = 0;
        }
    

        public static BuildingInfoHudPaintable getInstance()
        {
        return BuildingInfoHudPaintable.instance;
        }
    

        public this()
        {
            this.jfields_BuildingInfoHudPaintable();
        NumberStringHudFactory numberStringHudFactory = NumberStringHudFactory.getInstance();
        NumberStringHud productivityHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        NumberStringHud efficiencyHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        NumberStringHud healthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        NumberStringHud maxHealthHud = numberStringHudFactory.NULL_NUMBER_STRING_HUD;
        {
            BasicHudFactory basicHudFactory = BasicHudFactory.getInstance();
            BasicColor basicColor = this.getBasicColorP();
            int32 textX = this.textX;
            int32 y = this.y;
            productivityHud = new BuildingNumberHud("Productivity:", 999, basicHudFactory, basicColor, textX, y, 1, 0, true);
            efficiencyHud = new BuildingNumberHud("Efficiency:", 999, basicHudFactory, basicColor, textX, y, 2, 0, false);
            healthHud = new BuildingNumberHud(this.HEALTH, 99999, basicHudFactory, basicColor, textX, y, 3, 0, true);
            maxHealthHud = new BuildingNumberHud("/ ", 99999, basicHudFactory, basicColor, textX, y, 3, JString.length(this.HEALTH) + 1, false);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
        this.productivityHud = productivityHud;
        this.efficiencyHud = efficiencyHud;
        this.healthHud = healthHud;
        this.maxHealthHud = maxHealthHud;
        }
    

        public override void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        int32 totalLength = JString.length(this.HEALTH) + MathUtil.getInstance().getTotalDigits(this.currentHealth);
        this.maxHealthHud.setX(this.textX + MyFontProcessor.defaultStringWidth(font, totalLength));
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public override void setBasicColorP(BasicColor basicColor)
        {
        base.setBasicColorP(basicColor);
        this.productivityHud.setBasicColorP(basicColor);
        this.efficiencyHud.setBasicColorP(basicColor);
        this.healthHud.setBasicColorP(basicColor);
        this.maxHealthHud.setBasicColorP(basicColor);
        }
    

        public override void paint(Graphics graphics)
        {
        base.paint(graphics);
        this.myFontProcessor.process(graphics);
        this.productivityHud.paint(graphics);
        this.efficiencyHud.paint(graphics);
        this.healthHud.paint(graphics);
        this.maxHealthHud.paint(graphics);
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y);
        }
    

        public override void updateSelectionInfo()
        {
        BuildingLayer buildingLayer = ((BuildingLayer)(Object)(this.rtsLayer));
        this.setName(buildingLayer.getName());
        this.setAnimationInterface(buildingLayer.getVerticleBuildAnimationInterface());
        this.productivityHud.set(buildingLayer.getProductivity());
        this.efficiencyHud.set(buildingLayer.getEfficiency() / 100);
        this.currentHealth = buildingLayer.getHealthInterface().getHealth();
        this.healthHud.set(this.currentHealth);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.maxHealthHud.set(buildingLayer.getHealthInterface().getMaxHealth());
        }
    

        public virtual void setRtsLayer(PathFindingLayerInterface rtsLayer)
        {
        this.rtsLayer = rtsLayer;
        }
    }

    public class BuildingNumberHud : NumberStringHud
    {
        public int32 baseTextX;
        public int32 baseY;
        public int32 row;
        public int32 prefixLength;
        public bool positionBeforeMeasurement;
        

        public this(String label, int32 maximum, BasicHudFactory basicHudFactory, BasicColor basicColor, int32 baseTextX, int32 baseY, int32 row, int32 prefixLength, bool positionBeforeMeasurement) : base(label, maximum, basicHudFactory.ABSOLUTE, basicHudFactory.HORIZONTAL, 0, basicColor)
        {
            
            this.baseTextX = baseTextX;
            this.baseY = baseY;
            this.row = row;
            this.prefixLength = prefixLength;
            this.positionBeforeMeasurement = positionBeforeMeasurement;
        }
        

        public override void updateMeasurement(Graphics graphics)
        {
            if (!(this.positionBeforeMeasurement))
            {
                base.updateMeasurement(graphics);
            }
            Font font = graphics.getFont();
            this.updateMaxWidth = this.baseTextX + (this.prefixLength * font.getHeight());
            this.updateMaxHeight = this.baseY + (this.row * font.getHeight());
            if (this.positionBeforeMeasurement)
            {
                base.updateMeasurement(graphics);
            }
        }
    }
}

