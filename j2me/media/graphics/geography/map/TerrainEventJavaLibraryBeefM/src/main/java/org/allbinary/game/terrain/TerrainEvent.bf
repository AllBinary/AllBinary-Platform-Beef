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

    public class TerrainEvent : AllBinaryEventObject
    {
        public BasicTerrainInfo basicTerrainInfo;

        public void jfields_TerrainEvent()
        {
            this.basicTerrainInfo = BasicTerrainInfo.NULL_BASIC_TERRAIN_INFO;
        }
    

        public this(Object basicTerrainInfo) : base(basicTerrainInfo)
        {
            this.jfields_TerrainEvent();
        
        this.setBasicTerrainInfo(this.basicTerrainInfo);
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("TerrainEvent: \n");
        stringBuffer.append_("LayerInterface: ");
        stringBuffer.append_(JR.toString(this.basicTerrainInfo));
        return JR.toString(stringBuffer);
        }
    

        public virtual BasicTerrainInfo getBasicTerrainInfo()
        {
        return this.basicTerrainInfo;
        }
    

        public virtual void setBasicTerrainInfo(BasicTerrainInfo basicTerrainInfo)
        {
        this.basicTerrainInfo = basicTerrainInfo;
        }
    

        public virtual void setBasicTerrainInfoForCircularStaticPool(BasicTerrainInfo basicTerrainInfo)
        {
        this.basicTerrainInfo = basicTerrainInfo;
        }
    }
}

