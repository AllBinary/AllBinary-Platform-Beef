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

    public class MineWeaponResources : BasicGameResources
    {
        public String DROP_TEXT_RESOURCE;
        public String DROP_RESOURCE;
        public String DROP_ICON_RESOURCE;
        public static Object instance;

        static this()
        {
            MineWeaponResources.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_MineWeaponResources()
        {
            this.DROP_TEXT_RESOURCE = "/mine_drop_text_20_by_20.png";
            this.DROP_RESOURCE = "/mine_drop_20_by_20.png";
            this.DROP_ICON_RESOURCE = "/mine_drop_icon_20_by_20.png";
        }
    

        public static MineWeaponResources getInstance()
        {
        if (JR.same(MineWeaponResources.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            MineWeaponResources.instance = new MineWeaponResources();
        }
        return ((MineWeaponResources)(Object)(MineWeaponResources.instance));
        }
    

        public this()
        {
            this.jfields_MineWeaponResources();
        String ROOT = "/mine";
        String SMALL = "_20_by_20.png";
        String MEDIUM = SMALL;
        String SIZE_FOUR = SMALL;
        String SIZE_FIVE = SMALL;
        String SIZE_SIX = SMALL;
        String[] SIZE = new String[] (SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX);
        base.init(ROOT, SIZE);
        }
    }
}

